Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797608909;
	b=WxW+swPHPGuXF978Yp6Tim+pa+awG37y13hXhZLWcQCSIEXlraageZ2YvTDZG82Q0Y6e
	 gfwbyIuIuNAsqL3puYC4OwqIZ+v9p2gOx0yQNjWGebuoX3YPK3I+HPltUYPiHh+JOvIpo
	 72gB9gpAZreYKdYoc8R7fZmLi7mAtINgyI576kWkYdR+hY7Wx1j4Lg+tkABVEC8jQftbB
	 qqG3BugbA454+ZhrZb3CYnIhS+CELjWC8mJXHFAHOskP/7FGfmIO5to2oeaxBRKr/LmkF
	 DmBYxWNb+6l+ZVJztB7RnBt1j0CMcdA+hKtEg3k+bef6qeOVY64XDpRE8+Z4399A8hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608909;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=scd6YdMnbmjTs1OCtNpF99YmZ/iHBJPvwvDzOKaghrc=;
	b=1c+SB0k5uVbu8xINd40tXqz4SdP9ikUbzdKcnCsJyA1klSsmdWq0tandBGnAdMJC2qXR
	 AJRP+3zGtJY0NeO29WTIRJcY5xWrBquvWqRnnp+EecIojNxERsVYVVhiwWAbiJOzJktbt
	 wkQIfWr0DhPEN31lZmdSKAOH6HCOoipuXTYK5EiO1d3Y1Hx67HdI8dhyf+OOxXaGJnZuT
	 J67zD8XmEFtBjAaECU4C/THSDS1e3b9Z9cprq8RZ1LYrysfTo86FExueyxmeXYA4ZfgzE
	 T+fqOa8ieWptFVe9lar4yaJa/sf2FREfp+jtqS0RjHjkSROXfFJnZlH9UTopX1yxsEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfS7eGuX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2798606A33E;
	Fri, 18 Dec 2026 15:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfS7eGuX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797608908;
	b=OTVG7K5y6WnQhEmJ4B8cJAy3fpdNQe66H62+YzSuwlc5pUhiPslrRIwJFHsFUevpylr/
	 GcTgnHRPm6ugSIOAs72M0AISE2hU+i/yjv2wAbyB/qeFyeMJzZj/dJq2AfO5i/jiImA6/
	 1TK01vFFM66wl9yRmes2Taw+pl2k2xtXq4X6Z83WOShNbgzew1WRWONzYluMex6d046Hb
	 LNjutk9rT6J8LYQBjBTx3wSmw5wOJybms+jOOLyBvDamrR8vf4+ycdBeyNu92dhTdsWis
	 y4W8+9v2esCjyB8IabZKVXafRndKIQy/ITUeDpvyjK86FYWveZG/xH2AT6qtccIdjcQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797608908;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=scd6YdMnbmjTs1OCtNpF99YmZ/iHBJPvwvDzOKaghrc=;
	b=mBNvSeIb+2Lxcq0R7V+NzBIilRs+4yTl97cAZ14W32Vnsf2tED5zANSaiIvbofILs9q0
	 /dW3MFckbkq876+J723VG15hH9dlTyD7tY/kORSJ/YZVci/M1VAFqylYxCRlDPK0egIN9
	 OWQo9mpLUFJNfmkaorzBoNkXXeEAn4EIxHmQtifpJPYWGlyCCbxjNpBtPrnjMR5x3PQis
	 uiMzf8e7BEwA14aIzfEzJb/2/JyRGDpw3yUKVBv9rSdlhgw656SQw2Fn/mfl2ZTmay6d0
	 r9yX73RhuL3+Ec/LNBXykYDxehKbBdglFRR9wfdZ2vErHnt4u8xWCBKiaaXBUwz58Uw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 879971F00AE7;
	Fri, 18 Dec 2026 15:48:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608908;
	bh=scd6YdMnbmjTs1OCtNpF99YmZ/iHBJPvwvDzOKaghrc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=JfS7eGuX3RveMQEreqG9iaZ5vi/zVPQifWPsbytFbJGyi6DMyoag1kfZneWuq+UWw
	 /ZzCcL/7gjvfl6IxyFdVggEqgNCynQBofpYOtC0KO6XUmJzv17GYFFn0147jYa3Qlg
	 uXz+ZWU3XGMw3hxBlvbkQvSrjrkQk9/guIJXPkQ8nREfc81dEQD/ejzlP6cA3g9m9Z
	 YGZ7z+Xwr7TYJuNQlLaq5th7zkktt2J4uqfJr+yuy8z02V4kU+03rsWpBSGEWZcZ0d
	 Fd3NVVPPIzAKJFAymt2BO0JB5vY/P68hMuI/pms3kveLkl7zpDTpX+Glk0o0gKS1H0
	 RuR5W1qdPO5lQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 12E6E55392;
	Fri, 18 Dec 2026 15:48:27 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 15:48:26 +0000
Subject: [PATCH v2] drm/exynos: Remove conflicting framebuffers before
 registering
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-drm-exynos-aperture-remove-v2-1-8d86649ed765@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CMBAG0KuQWTsJlJ80XsW4aOFTakJLZoBgC
 He36vJt3kEKCVC6FgcJtqAhxQxzKagfXXyCw5BNpjRdZSrLg0yM/R2TspshyypgwZQ2sLNNU/v
 Wdi085WAWPML+y2/3v3X1L/TLd6Tz/ACcdgcofgAAAA==
X-Change-ID: 20261218-drm-exynos-aperture-remove-a8443b5865eb
To: simona@ffwll.ch, sw0312.kim@samsung.com, airlied@gmail.com, 
 krzk@kernel.org, inki.dae@samsung.com, kyungmin.park@samsung.com
Cc: peter.griffin@linaro.org, linux-samsung-soc@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 alim.akhtar@samsung.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797608906; l=2589;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=pqtFO1aDA2Z89IsYMYCXSZiGKbt/bOQso5mkB+wWQMc=;
 b=eteKdQPkZWzIkXb6TePRZ0dRZszztRDNPu8zXT8fp632DZJevXR0ifEbttguD9W1nq0fT98QE
 NW2fBPSuJjUBtwa3b+9jsq3/ZuO+Dhu7va2qmnibkbXlHAydPFXmvA/
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

When booting an Exynos platform with a bootloader-provided framebuffer
(e.g. simpledrm via simple-framebuffer), exynos_drm_bind() currently
registers its DRM device without removing conflicting firmware
framebuffers, leaving two DRM devices claiming the display.

Call aperture_remove_all_conflicting_devices() after all components have
bound and before drm_dev_register(), but only when at least one physical
Exynos display CRTC (EXYNOS_DISPLAY_TYPE_LCD or EXYNOS_DISPLAY_TYPE_HDMI)
has been registered. This avoids tearing down an active firmware
framebuffer when exynos_drm_bind() only binds virtual VIDI or
non-display accelerator components (such as G2D or GSC).

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Changes in v2:
- Only call aperture_remove_all_conflicting_devices() when at least one
  physical display CRTC (EXYNOS_DISPLAY_TYPE_LCD or
  EXYNOS_DISPLAY_TYPE_HDMI) is bound, avoiding tearing down the active
  firmware framebuffer when only virtual VIDI or non-display accelerators
  (such as G2D or GSC) bind.
- Link to v1: https://lore.kernel.org/r/20261218-drm-exynos-aperture-remove-v1-1-f8a2977016e8@gmail.com
---
 drivers/gpu/drm/exynos/exynos_drm_drv.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_drv.c b/drivers/gpu/drm/exynos/exynos_drm_drv.c
index 9ee3008..ad8cc6a 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_drv.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_drv.c
@@ -7,6 +7,7 @@
  *	Seung-Woo Kim <sw0312.kim@samsung.com>
  */
 
+#include <linux/aperture.h>
 #include <linux/component.h>
 #include <linux/dma-mapping.h>
 #include <linux/platform_device.h>
@@ -24,6 +25,7 @@
 #include <drm/drm_vblank.h>
 #include <drm/exynos_drm.h>
 
+#include "exynos_drm_crtc.h"
 #include "exynos_drm_drv.h"
 #include "exynos_drm_fb.h"
 #include "exynos_drm_fbdev.h"
@@ -282,6 +284,13 @@ static int exynos_drm_bind(struct device *dev)
 	/* init kms poll for handling hpd */
 	drm_kms_helper_poll_init(drm);
 
+	if (!IS_ERR(exynos_drm_crtc_get_by_type(drm, EXYNOS_DISPLAY_TYPE_LCD)) ||
+	    !IS_ERR(exynos_drm_crtc_get_by_type(drm, EXYNOS_DISPLAY_TYPE_HDMI))) {
+		ret = aperture_remove_all_conflicting_devices(exynos_drm_driver.name);
+		if (ret)
+			goto err_cleanup_poll;
+	}
+
 	/* register the DRM device */
 	ret = drm_dev_register(drm, 0);
 	if (ret < 0)

---
base-commit: c4edc0fc0f5d6878548448c593fe115ab25d00fa
change-id: 20261218-drm-exynos-aperture-remove-a8443b5865eb

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


