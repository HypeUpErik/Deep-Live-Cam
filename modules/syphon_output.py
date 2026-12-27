"""Publish live frames as a Syphon server so OBS can pick them up by name."""

from typing import Any, Optional

import cv2
import numpy as np

SERVER_NAME = "Deep-Live-Cam"


class SyphonOutput:
    def __init__(self, name: str = SERVER_NAME):
        self._name = name
        self._server: Optional[Any] = None
        self._texture: Optional[Any] = None
        self._size = (0, 0)
        self._disabled = False

    def publish(self, bgr_frame: np.ndarray) -> None:
        if self._disabled:
            return
        try:
            if self._server is None:
                import syphon

                self._server = syphon.SyphonMetalServer(self._name)
                print(f"[syphon] Publishing live output as '{self._name}'")
            h, w = bgr_frame.shape[:2]
            if self._size != (w, h):
                import Metal
                from syphon.utils.raw import create_mtl_texture

                self._texture = create_mtl_texture(
                    self._server.device, w, h, Metal.MTLPixelFormatBGRA8Unorm
                )
                self._size = (w, h)
            from syphon.utils.numpy import copy_image_to_mtl_texture

            bgra = cv2.cvtColor(bgr_frame, cv2.COLOR_BGR2BGRA)
            copy_image_to_mtl_texture(bgra, self._texture)
            self._server.publish_frame_texture(self._texture, is_flipped=True)
        except Exception as exc:
            print(f"[syphon] Output disabled: {exc}")
            self._disabled = True

    def stop(self) -> None:
        """Retire the server for good: a late frame must not announce a new one."""
        self._disabled = True
        if self._server is not None:
            try:
                self._server.stop()
            except Exception:
                pass
            self._server = None
