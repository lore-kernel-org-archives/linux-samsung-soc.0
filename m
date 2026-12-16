Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410797;
	b=t/zPg1ZZ6GJSGxwZOs1ajwlscLwwlHkyWlv7nHhH4Q8qh9MLZK4xVF3gLNNrrQ+q3p7v
	 kRkCBgv4rJfOUKzKFL4PM0WcYnNuA9j/0ZetE82BcQ2sD3clLlaY74SVHroBrBhbMOh1A
	 PnCeWH9Wv3VY9tzHTDSmfgBkJjJZUh9l+If8LUJK5DXFrdQ5d3a0EoBHey0YWqKSRzzA/
	 rh8sZ1N/eIqsmATH1AUFE5q3a25OPF5YPEQuhFblfuDVY9s5RJyriWDuzrE1GleClcdIb
	 6cBD6MelgZFgg7+1m8oW2ZB1Weakgo+rTssY26ZgCtr6Z527jg3nzcJg6VwKaGe5T6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e/58SAXSiq9xDKD+xNVw/Qm6D8fUqLTsm/NoIfzuPfQ=;
	b=HjbS9NSyw6VQiGGCvwdPNzjBZ0OwVz6rH3SMslc9eCr3QhBrdm6ryzabIupOljuYTKs0
	 G9Rn5wKp2EGtYnnIwcOnZj9N9o4DNRtUPXLG2DzjjGWPZ6laZTH8Hbtco2PSiK3lX3Kt5
	 yoamFruDXDCPgGH/bnwBherGw+2agDM6fB9XH4A+hQeBcwuCkEE8BmXVCGDso/rxdwKOx
	 LH1O6fOOlBNuTHT47BiS6Mk/z4kiZ87q/sjZy5jpFY4SdEam+cdGTIxTkT+W8iTsLsBW+
	 bvftljeVkuOuBOGwh8baMLQ6rcdOzVjHxJGS2M55lvlso+n746OOwXmSXQl5S7HTfaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Z3php5u1;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EB1606A321
	for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 08:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80EB1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Z3php5u1
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so777528b3a.1
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 00:46:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797410797; x=1798015597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e/58SAXSiq9xDKD+xNVw/Qm6D8fUqLTsm/NoIfzuPfQ=;
        b=Z3php5u17LKQ0X7BH85wzJojVTWVaXposdsV8ORy3iHiNcpNFKTCnD69N+G50e29RP
         Rm0+vj7oXV/yJ77HpmfVgKotbjff40gMh1oNuraz7GSoCDCbA9SZIKYfMvBVG6tO7+Gz
         Vk0psKTH+HzgbUaDwqSgAN+7FDA2vO/Pi5LP4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410797; x=1798015597;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e/58SAXSiq9xDKD+xNVw/Qm6D8fUqLTsm/NoIfzuPfQ=;
        b=hzsQgZBjGVbCKxVKU9CMDiyzwzDSxUel4PpxQezdOUUq5DPcAnFTxa94qpYYV3oAWe
         mC+zN6SphqikuKe8gWyoWa9nK9Wywco6JpruOblKTX70J7ESQhbAfwel3/tZn8mX7vGM
         DTzRva6mQZC6Md+5Wk1SBU2luVk+DbklkgVHvL1zZeJMaqJoNEbMHZkHxKTZ87Duh/RH
         jL0LO2zqexTM0zM7VNsBrD4y1AAw1ff+PgBFZOXBRcD2g2kCO26qDEn4kd7zj/9DOpW9
         wGffsH/+2zhFZVtbi5MLyltXgmY4ytRKmcXyLydCuQD+FOqGsHpLJGZPNBG0aAI/tOPu
         Z/lw==
X-Forwarded-Encrypted: i=1; AL+hErG8i58Ve11Tl0tsIFR5ddnkD8uBVcUGEUUYDVVixuOkAjAD09FVBUe+oWHsmoWe7YNtYce7aHmj2PPSy/aXTo9RYA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGdSlmb/73X9cqdZMqUYBUxb/c4yTb+vmEka74ggdsmlBsAIETB
	TLuLmwQYpaFdmL5mOre6t8lUHZcli1TM9GlWp1glbuSexNpoti3dxbWH4dojzwU2+g==
X-Gm-Gg: AZFdTZdbGVuwv6l2BtdbMnOQAlg2UQR4+FZFqR3vBB77rPsIdT9Z4TbGznO4RZNMKvw
	7/mNzXbTB90PTA6ttbpfyQlX98VVvYnxi6g5nObQrUHIGDKcLtb3GjdZKbU15TwVkAGGDnnFSW1
	QFMjdsDLL5r61PULMzcwn5fIpPWjrZeHCVrJoQZJ2uPMqeOUh2wzDW/FgidObEJBpl85WEjEpc8
	o2eqUBMAFvBYpv4gR7VQzOGQXVEtn/qOhGfekAPC5olkW/9ySEMqlnosIXEPyTm0muaXr1B7mo9
	A+5BxwaIlI3hvdNHPfz4vCN2RfoCha9UtVoJm4Bg0v0kLCNpxsDhfxD5OUNzb1nVBZlfU0RzRHE
	4yfWQ8jT44UbmjBmW70P72QfGOE0PX6CcQa4np1W3fITxG2hVsLZ2AJyYJXuVUqp0zKkhKCxNQV
	7mNueIkH/C+Q5Swzke6fR5/KCIWiz3UnW3k+PhZ28rge2xemHtdwlDBeiv1UqzReUtQ07/I5kx7
	Uzkn1guG2ilbHhcXUo8Z8+Qy89JF11tTQVzf4sEmM7miyciHNh6zdB9+mpB1pgbOEsXmo0H9NWY
	BzWr/kKZZjiMm3MzEKDmkEM6TOzy/TrdcNYUuepaEUQeZtGuFXfgYw7ay1pI2kyCA3PC2VrPo6g
	dD/3voLc=
X-Received: by 2002:a17:90b:1dcb:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b94c9896a4mr1157502a91.24.1797410796646;
        Wed, 16 Dec 2026 00:46:36 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:c7f7:bb47:1ee2:f28c])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b94aefd74asm1710125a91.4.2026.12.16.00.46.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:46:36 -0800 (PST)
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
Subject: [PATCH v2 2/3] drm/exynos: mixer: Update MXR_BIT_INTERLACE in mixer_commit()
Date: Wed, 16 Dec 2026 16:46:19 +0800
Message-ID: <20261216084621.861491-3-wenst@chromium.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216084621.861491-1-wenst@chromium.org>
References: <20261216084621.861491-1-wenst@chromium.org>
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
- Inspecting the unadjusted mode->flags instead of adjusted_mode->flags
  leaves MXR_BIT_INTERLACE out of sync with adjusted_mode whenever an
  encoder or bridge modifies the mode.
- Non-atomic __set_bit()/__clear_bit() on ctx->flags in
  mixer_mode_fixup(), mixer_enable_vblank(), and mixer_disable_vblank()
  can race with each other on an active CRTC, since atomic check and
  vblank enable/disable do not share a lock.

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

