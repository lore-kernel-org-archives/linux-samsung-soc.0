Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319463;
	b=dwf4WQtVOUnYKjxjCzDq01d6OizNKFFWaLwrj2TPeFkSxLRNt4qaYklps3V+zOMEALYk
	 dQ9+8r4qVz33vqbN9Eb4mEQUc1deaym2x3MdR6z2qf/YaVf9X7syzp0OuduYyNxY5c9AH
	 QdI+/44XCUmmr0LGVSdUD0Z6sJrMUXxL0TcLYR9tT9hJUhW25SFKeHqTMq4Ett0isXDWz
	 outnkNh+MZxUI4LiAvvloBvfNMUjHH9yogKh1Y+ofuLXqbLEDmrQGwb3tIAUxTsfSshQG
	 kD0cP1pxUEfN5dM7Lf9jNf0eSHwZYoh+m2SnOPPV9g7av43izhHI++YevDo3c9pA5Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3s/c7GgR2tXHb/9oYUwGNMt8Bcw3iXMRSrLFyupQvdY=;
	b=5CfXt9LGebxS1gqDPERFf0getuKhA1XcPwdu44A0v1IoXh/juq7PxLEQWlG4UGZDI6PC
	 3iLZ+eFdOshNwKLD9YdZPwWA2obew/1T7XKJW4WZ7tY0XKoGaeWripa0qD4L71WDzJv84
	 mIgqFrg8DF4z1k6ZUn6Qdet/F87xH8jz96cG8Z0DoED/v+IlQhvT+u5X5ES/OO04TFjH1
	 fYWCjcEnPAS8eSxIeP9fIpCXoiKUm7FWv4FI7nefwE3gX2OeytPmtOSHpgAY3UfoCKO16
	 M4kp0UOfwhSCzP5TU1+pc5zBeruBtHoG28zYeohiMkIdIgqehumer1SrBvP/ow90jgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="Ci/blWst";
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74820606A31F
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 07:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74820606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Ci/blWst
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so176948a12.0
        for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 23:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797319463; x=1797924263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3s/c7GgR2tXHb/9oYUwGNMt8Bcw3iXMRSrLFyupQvdY=;
        b=Ci/blWst9p4DtwidW2MX42C6giOOxc57MrPENJ/3ObBJmukaGMR9kYRQN+BwdSQGsn
         NxZS1E+alc066g4YN41DrusHPsUTGIciFP6VmsCgAPMyqcJGlfY8P0MUB1bBQzPYzxpa
         XDwGhJMQqC3ceN9iOYKEDN+McSbFPXXcLsiqI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319463; x=1797924263;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3s/c7GgR2tXHb/9oYUwGNMt8Bcw3iXMRSrLFyupQvdY=;
        b=2nKLRtRkM0TMG9hqlSWhAdZjNe2qzGeeSWbGvkf+4RKvRqEueMDsGYd1WQgX1PGfDT
         HGJl1zSq+7NYZExDX0Nhn8opK8UHg1e8t1d1UnRb2cxlDKlZdXWeNbUmdg/O+o0BOpBr
         Tx6kq8+GQFBYx0QDFmlaccdBuP9cPALjWBumU2+qynMhJAjnuQx1c3kLoUwtI6mAVXaB
         PawaYdz9U0GLyLyur/bbtmV487FOrGWnEzR8m24XHowEE/IjOShrSKDD8KigpOiIzmtb
         TrCZowSL2F3zVXEaNQLCOeKb0JzcWUXoYIrTh/WD95hVZJNrAshiDAs/+6M3C1/I9elV
         BAWw==
X-Forwarded-Encrypted: i=1; AL+hErHPSHrG+vV9KNysvz84ZjrpNTt3ddX2OU9HxEVxvKzVBGRK1yerIbAzorPcxYCvr9quSmLI7w6Kl1V5UkusddlH8g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGZwDOWPsJIpmbu4yNyBJjoSp39Vm8Evhpz3Xom/qqNvUU1PEOf
	5WCk+WmBirNQoHONeR5OZKOnz4oqHlg/5CiTZ8hi1QaMnpHA7jXXSZMNpS1vruZ1HQ==
X-Gm-Gg: AZFdTZforGAvSu5ITnxovuyftjfzHcWLtEMABKQAvyIGJ9c1mRDFPeHvPxfYR8rf5pE
	KVRliH0ywZxHm/44AZxT7u5YidskmSf+8kFob4SpSRIUB+gKdwV5b7d96HDSSqy5O+ximOTGCv4
	ANPBmCUx5xMmZxbN2fRp1+ogzO/empwnlTC7AGQX1+3irOiAc4Ga5cAiH08qxncB9lX/GMxmOQX
	BN80Xg3DX/BATLWP27x761RFForP2NOe4Q79gCagmrZHqz4VZ56is3OmwwxKhiuneoJ+2VLI5GG
	mM4C5OB8ijHPTJYDC0Tx2HOzZe8F6JqLGnmxvjsEBIovAHSxgjHzyKTQoiSE9/x8C6t3/+gKyPE
	CJXx0mNpZVoymsWYC0CADrO1k/7L71+zbUlV4j1zjuxNCvqjx+3mUzPt8VjymOrbbSJRbm/aJO4
	//Proca6zD9mp6Wmh0r8WmYBhx2FFteAT61hBhxgg7k/A4IHC1f7wg4H+wZAR+1AstPeNVar4r9
	EO3DQAOxreKD/5a2gb1t+mGTx8mxoEVcv+tPiVhQ9nxqdWgOeJpIlnkbLqO4v+3Uv+VkRyh8fAu
	B/RpPVa/LzSi2AU+qoLB9f6/o2vlgXXf0rGNs6qkoW6stVyw30yony8PaEFDqgzf4zxGnxFkzET
	fA/GS1qk=
X-Received: by 2002:a17:90b:1643:b0:3b8:ba9b:d4ce with SMTP id 98e67ed59e1d1-3b9314e8893mr1273023a91.58.1797319462534;
        Mon, 14 Dec 2026 23:24:22 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:29a6:a57d:f4d4:52ff])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f509cfbd50sm9803115ad.73.2026.12.14.23.24.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:24:22 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] drm/exynos: Fix interlaced VP scanout validation
Date: Tue, 15 Dec 2026 15:24:11 +0800
Message-ID: <20261215072415.2975393-1-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

Hi everyone,

This short series fixes an out-of-bounds DMA read in Exynos Mixer's
Video Processor (VP) interlaced scanout path, reported by Sashiko AI
review on "[PATCH] drm/exynos: Switch to drm_gem_fb_create()" [1], along
with two prerequisite atomic state-handling fixes that prevent the new
validation from being bypassed:

- Patch 1 converts hdmi_mode_fixup() to .atomic_check(), using
  &hdata->connector directly instead of scanning legacy
  connector->encoder pointers and returning early when neither
  mode_changed nor connectors_changed is set so adjusted_mode is only
  modified during actual modesets.
- Patch 2 moves the MXR_BIT_INTERLACE flag update out of
  mixer_mode_fixup() back into mixer_commit() using adjusted_mode->flags
  and atomic bitops, and switches MXR_BIT_VSYNC in
  mixer_enable_vblank()/mixer_disable_vblank() to atomic bitops as well
  so all runtime updates to ctx->flags are atomic and MXR_BIT_INTERLACE
  stays in sync with adjusted_mode.
- Patch 3 adds mixer_atomic_check() to reject interlaced modes when the
  VP plane framebuffer height is smaller than 2 * fb->format->vsub,
  keeping the bottom-field pointers (VP_BOT_Y_PTR / VP_BOT_C_PTR) within
  validated buffer bounds.

This series has no dependency on [1] and should ideally be applied
before it so that the drm_gem_fb_create() conversion does not widen the
out-of-bounds read window.

Other pre-existing issues noticed during review, left out of scope for
this series:
- hdmi_atomic_check() still traverses connector->modes without
  mode_config.mutex (which cannot be taken inside atomic_check due to
  lock ordering with drm_helper_probe_single_connector_modes(), where
  drm_mode_sort() mutates the list after dropping modeset locks);
  exynos_hdmi and mixer_mode_fixup() also still read crtc->state->mode
  rather than adjusted_mode in several paths when a fallback mode is
  picked.
- mixer_mode_fixup() still mutates ctx->scan_value during atomic check
  (orthogonal to interlaced VP scanout).
- exynos_drm does not call drm_crtc_vblank_reset() at init, allowing
  vblank enable/disable before the first CRTC disable (mitigated for
  ctx->flags by Patch 2's atomic bitops).

These fixes and commit messages were identified and drafted with an AI
coding assistant (Antigravity / Gemini 4 Neon) following the Sashiko AI
review report on [1]. All patches were compile-tested for arm64 with
LLVM=1 W=1, and have not been runtime-tested on Exynos hardware.

[1] https://lore.kernel.org/all/20261209092741.3169037-1-wenst@chromium.org/

Thanks
Chen-Yu

Chen-Yu Tsai (3):
  drm/exynos: hdmi: Convert hdmi_mode_fixup() to atomic_check
  drm/exynos: mixer: Update MXR_BIT_INTERLACE in mixer_commit()
  drm/exynos: mixer: Validate VP framebuffer height in interlaced mode

 drivers/gpu/drm/exynos/exynos_hdmi.c  | 40 ++++++++-------------
 drivers/gpu/drm/exynos/exynos_mixer.c | 52 +++++++++++++++++++++++----
 2 files changed, 59 insertions(+), 33 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

