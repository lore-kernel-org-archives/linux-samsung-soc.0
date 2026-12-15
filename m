Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319472;
	b=yHVqsoqpxPlyisa8G3NolYJnwXslgvX8qJLNe7NxE6Kf0gBvAuhfOYuhQ4UtPDAcvFGI
	 AGlIDnQjNn3510SirtYwFIkZKX+2Xv8PiWiov5FMxuIkBQogPPuHt3divGBM9BZU3qKw/
	 SZkWbah78oX4dR03/CYKccm1zTcCCrRw+lQbFQ6CJgac610vG4c5mnQEkBDSneZaooftf
	 yBODGe4e3r7rftZWxJ/2GYe7+mcOgau3hi0zVM0xLVKmZ3x5Dkm7o1FPBWlS+fGQ5PkDH
	 MvCPjC//JviFqef0EcjsfodakGoxkFeF+4aCJq94qEX0Uh2BfzBcAP5raeIlgGR+t9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2qYxCAK+FYbrBAfgjQlHW35+rOjjVwMOeiBe8ej7vj4=;
	b=oOXYNvkEDbOXpC1iLnDik5OJckT6Y2lgR5R9xraO9blTH17BSh9oHqMxKxFY0HxY1EoG
	 TzwJhM9mf93/xfRq/0JrlrRkN99nSK++dm0efCJSGJ7KbI7fW0fERXMb4XCirhJrN+0s6
	 BBcWvbKsm3xaS0IoCrbzWb0aAUJwF6mq6geJdUOgDBMszx2enZ7yuA2lXxnrEoJMrH9Tg
	 tdODwOCvABzZTApD6xNGwGCJqhttYGyOht0Gy9MbkXAontY+erDJjfkH2dXNu3JJbKMSO
	 0jUD4+unNPVSz2L6kq40MUF/MGJSVeT8kj2QHTod66MTXN5VbvmxPOdxInd+9zF/CsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=C8uzOgoZ;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A1F606A683
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 07:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62A1F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=C8uzOgoZ
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b439e37813so256075a91.3
        for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 23:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797319472; x=1797924272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2qYxCAK+FYbrBAfgjQlHW35+rOjjVwMOeiBe8ej7vj4=;
        b=C8uzOgoZQFzbL1yGBzH7tWuf//cEOGUzYPoL6LiDVFZbN4x/Cdei4eVZq/v7yLJIOJ
         KVCRtejHjTqC7G8gPCztDg+w/nnLXCv+8RujBb6/WH9A43ob6ZISgl1YPz5BBHuIWlV5
         Oty/Q9LVzUSJA4gColo/VlQ3LAlZh0nBZdvjQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319472; x=1797924272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2qYxCAK+FYbrBAfgjQlHW35+rOjjVwMOeiBe8ej7vj4=;
        b=fXDhXNHOM4GHvGec+tzIoA9Yaa6L+HIFSQ3OeNdDkPzxqaWU4nDbYxmiLtEXt9TJJH
         WWay1Q6W68PiMccJW74rrnIO7+0lLuWTd3rU13SSMzoP5QxXqKsk3IteL/T1HT1ymcmE
         7LqCUsdk98zsA4srlwBeV+jNZySQuoYiOgHm7uUf/YZtQjwPWWiB4f/kIusqgsEz20vX
         JQpYqmZotXBGKr9p8t9MoiA4Xk0A+trIun/MnHa/Cg6oNvpk3IGY9I4Ui/s9X+4pWKYW
         vue1oZVkxQvUJL8JAfG+JhXKroK19Ap7ZX8vCYoE+kJndVBs4TSotIphrGqhs0HYsiyN
         9shQ==
X-Forwarded-Encrypted: i=1; AL+hErEkM/iYjhS4M3d82BVUe0jEWhXACTGEozM7BvjRgVWZe16AZLQq8wBf8EPfJrImMvL7g4bLoOJ2Ub/CWdB2yh6ggw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHYgRRpyW8ZyS5HtEDs9VdgLiFgrWN57gx6COhW2oXv+KD2Bw4C
	plxiqv1dz1YgJ3LhIfbV4Tg52yArCs5XTke8V1UKD6BbLeB6JQgLjWssTRtwDidFGw==
X-Gm-Gg: AZFdTZeVMDL3R3VVcZFkfcbyLTghPDNjMi2IdGon3z9lh9I2nKefKANumxESrWBfLpm
	Cfg4vvyPnfBRpUIwd6Cp5kQ9cu2nPENRlzUraDDRgVo4Tw2xuQQ6RhMf/ZdzBBSIBA8zhHC+NPX
	J7xo0/Sv6bqegjdys8YILd8mMeRokCjkZW3tYKvw7ITtG94RE3mxcSvHMdMpoZwnxwIjhzmleLH
	RpPP7VUZFHLu2XzeuWahFJfqgzoX2HT5yjy7VmtZEOWUfUuKGEqkFUoTdnZYZuo50B4gMIYuf1h
	nUSWsntxvX3Q51AtRl8z72QGRa8mHQnJIK5DXPA2sJlR70P0/ojiT6tNDKxSxwDhSL71dNELUm0
	rCC1H38eZNV2dJU0Htla+OP7pDeOyjTQFqPPWlJW+zchOliRq02lKD8kmL2n3y7a08mhRxwEXUh
	VitAR74JJlLZZjv0VQDqFDNwWCbKdqfxxBSR6KQPWbcDFtoO86rEBTFb8I5iVEfIvZqEjeuTDmi
	soeQ4eZF/OwxuCVPf4s4RWtcV12PM9kz3xVR6Fb5dUlbf9Z2DUUNztU8iItV3gjwejVcL9yIcna
	JQp5deIPwpVhlO9cpg/5fggIvn5NRxdyivL7upx28P6wtIav/yXLwRwhN0uB7JqrDGVnL1cwMjH
	RlazHyA==
X-Received: by 2002:a17:90b:1dc7:b0:3b4:c0a:9b01 with SMTP id 98e67ed59e1d1-3b9314ac83fmr1118012a91.35.1797319471751;
        Mon, 14 Dec 2026 23:24:31 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:29a6:a57d:f4d4:52ff])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b934bbbedfsm2355789a91.12.2026.12.14.23.24.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:24:31 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/3] drm/exynos: mixer: Update MXR_BIT_INTERLACE in mixer_commit()
Date: Tue, 15 Dec 2026 15:24:13 +0800
Message-ID: <20261215072415.2975393-3-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261215072415.2975393-1-wenst@chromium.org>
References: <20261215072415.2975393-1-wenst@chromium.org>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

mixer_mode_fixup() currently updates ctx->flags (MXR_BIT_INTERLACE)
using non-atomic __set_bit()/__clear_bit() based on the unadjusted
mode->flags.

This violates atomic check semantics and causes several issues:
- Atomic check callbacks must not mutate live device state. A failed
  modeset or DRM_MODE_ATOMIC_TEST_ONLY check requesting an interlaced
  mode leaves MXR_BIT_INTERLACE set on an active progressive CRTC (and
  vice versa), corrupting subsequent vp_video_buffer() programming and
  mixer_irq_handler() VSYNC handling.
- hdmi_atomic_check() can replace adjusted_mode with a fallback mode
  from connector->modes whose interlace flag differs from mode->flags,
  leaving MXR_BIT_INTERLACE out of sync with adjusted_mode.
- Non-atomic __set_bit()/__clear_bit() on ctx->flags in
  mixer_mode_fixup(), mixer_enable_vblank(), and mixer_disable_vblank()
  can race with concurrent updates to other bits on ctx->flags
  (including during the initial enable after boot, since exynos_drm
  does not call drm_crtc_vblank_reset()).

Move the MXR_BIT_INTERLACE update back to mixer_commit(), deriving it
from adjusted_mode->flags with atomic set_bit()/clear_bit(), and switch
mixer_enable_vblank()/mixer_disable_vblank() to atomic
set_bit()/clear_bit() as well so all runtime updates to ctx->flags are
atomic.

This bug was identified and the fix and commit message were drafted with
an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested for
arm64 with LLVM=1 W=1; not runtime-tested on Exynos hardware.

Fixes: 0df5e4acf584 ("drm/exynos/mixer: replace MXR_INT_EN register cache with flag")
Fixes: acc8bf040c39 ("drm/exynos/mixer: pass actual mode on MIXER to encoder")
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/gpu/drm/exynos/exynos_mixer.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exynos/exynos_mixer.c
index 5da871e5ac9c..840d6911043c 100644
--- a/drivers/gpu/drm/exynos/exynos_mixer.c
+++ b/drivers/gpu/drm/exynos/exynos_mixer.c
@@ -512,6 +512,11 @@ static void mixer_commit(struct mixer_context *ctx)
 {
 	struct drm_display_mode *mode = &ctx->crtc->base.state->adjusted_mode;
 
+	if (mode->flags & DRM_MODE_FLAG_INTERLACE)
+		set_bit(MXR_BIT_INTERLACE, &ctx->flags);
+	else
+		clear_bit(MXR_BIT_INTERLACE, &ctx->flags);
+
 	mixer_cfg_scan(ctx, mode->hdisplay, mode->vdisplay);
 	mixer_cfg_rgb_fmt(ctx, mode);
 	mixer_run(ctx);
@@ -916,7 +921,7 @@ static int mixer_enable_vblank(struct exynos_drm_crtc *crtc)
 {
 	struct mixer_context *mixer_ctx = crtc->ctx;
 
-	__set_bit(MXR_BIT_VSYNC, &mixer_ctx->flags);
+	set_bit(MXR_BIT_VSYNC, &mixer_ctx->flags);
 	if (!test_bit(MXR_BIT_POWERED, &mixer_ctx->flags))
 		return 0;
 
@@ -931,7 +936,7 @@ static void mixer_disable_vblank(struct exynos_drm_crtc *crtc)
 {
 	struct mixer_context *mixer_ctx = crtc->ctx;
 
-	__clear_bit(MXR_BIT_VSYNC, &mixer_ctx->flags);
+	clear_bit(MXR_BIT_VSYNC, &mixer_ctx->flags);
 
 	if (!test_bit(MXR_BIT_POWERED, &mixer_ctx->flags))
 		return;
@@ -1094,11 +1099,6 @@ static bool mixer_mode_fixup(struct exynos_drm_crtc *crtc,
 						MXR_CFG_SCAN_HD }
 	};
 
-	if (mode->flags & DRM_MODE_FLAG_INTERLACE)
-		__set_bit(MXR_BIT_INTERLACE, &ctx->flags);
-	else
-		__clear_bit(MXR_BIT_INTERLACE, &ctx->flags);
-
 	if (ctx->mxr_ver == MXR_VER_128_0_0_184)
 		return true;
 
-- 
2.56.1.987.g2ec0ab4260-goog

