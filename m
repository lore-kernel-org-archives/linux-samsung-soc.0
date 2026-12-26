Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285702;
	b=1DRdUgvdjOsmgwC+mJiRCPMaJjcFrKnQuVzk+Abq78hlztj/TBjK5pVtx6xJfVpksg8a
	 am5smoTlwUl48nrBUdHEHdvl/u0frigolGSYJEsKZO5/lZBrLu1NLzVJDymhBrGM6s62Q
	 n/EiX5Q/y4R6zwTrO1s/KXkgXtOixXf5oAgBw+g8Hkrsl49TkWeXIgLZHM/bDmXs7ueOQ
	 RWvGRsOLRwnsuXNvXqdnQ13nX1mpwbeoUWjXCiW+k5P11AKxQjZLT8clBh9cmDLcDA08q
	 R/d/wKc189IzfWlMmLhkZBTeSjfCzMY9ecChz+4HF1v8EQALrfbVHmGwY4ZabGoiypg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285702;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=AlYVOYeZYiDlbbc/2jGjhm1mYI8/ByQHAiBLnJaULoA=;
	b=D0XNQeILTqLMlnZ+FiY2T6g6zsQRWzLiWPCi1rGOGbZWNUQBbs3RHINqMsWXQapvkgO9
	 LVpupfW6CKcT6S3vK3eZGCu+Aml5ux74lquLLLQ8p/9SHYoJhT451PxHhC7OQhTEFvn8e
	 HLoUebjhEYHIWZZlWx9nJ6btxwzE0cHRU1grEpIVlVcJGZmxFUGNeVKICMubRgwlSDw9r
	 3ldduRRw1CbjoukFs/gDWecSFGsANNiNGu04y3Y3BLArtO0bMdYWlwS7oLuBSXOnr+IXx
	 bwCUClw4w8+JZ0lX5pDIdRkkTtYIi0FJ5iSdm3aC6BBZA8lhkaEmViZUkC9KXkxGnEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=duE8zCry;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30433606A320;
	Sat, 26 Dec 2026 11:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=duE8zCry
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285701;
	b=d4Z+knGlfr1Lu1F29ZiUm0JWj340zmnhpjP795+5SE6htA6eda+IKeos0WPAZXd0B4/0
	 piMJTSiXKV4L8TWo0A8o3pB29j4yys57TPAqclIMPRpwpDeXekMebQYpz223NDaVfF3WZ
	 854znZSRvoZ6J2XB+3Zl6RIM55PvSsNB+x8vUngAN/wFXpbJg9UIkTMOonQXDcPO2fPnh
	 0pn8ERXxyWVGpDOJgB5Uj4lJgrDx1imCYMqHfJDxoKvlpQhCb6v5m7iU0rzm96yDNTuwL
	 6r+3jCpEeimKWpNfBbNTzsssa2Rdf/yoeouFSZJUWhgkB0eglCcNKcS9scGqlmkTweg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285701;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=AlYVOYeZYiDlbbc/2jGjhm1mYI8/ByQHAiBLnJaULoA=;
	b=ETJHsk6UUFdaWkOq/x/vEbgf3l1L6Zri5JJozZZJvjKwZeWBrMB2xMA1JUMNb21D25IM
	 nyt+/a81ru4lvqKKOZoiS83+wb/FeXTA7eydEPeTYrM3qEgMWHrsD2Gcw6VGW28GgIOMA
	 JIw34cIEftkZX4yVAWtVXpWmqbqu4S08u3mB/1auNnR7tcjPfvu25DdbEMHbgzfFzjj+g
	 OmZmekBCoAFdfktkBDDbkGlGolcy0kTQgtK+Z2zCcPSbLCxrdzfRJswaupXetmfycsH8a
	 lQhZoBiA9QJzQE1X2W9QLBMoiKtp4VG3o29N68hJzRM4d20A4T7rUkotM7IG49wdB+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 454811F000D9;
	Sat, 26 Dec 2026 11:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285701;
	bh=AlYVOYeZYiDlbbc/2jGjhm1mYI8/ByQHAiBLnJaULoA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=duE8zCry4c8vqQrKvYI1qJzmn7AYLPSdMci82/BqM4gGrvLrIq5Q4RMvhfkXZC0vA
	 lr8GiUA+ULDv5h4Ahwj5fKLEQDFQFE0w/CYw3z/UAGm/hrrxtiEDCY37nkNBenIxOq
	 gTwFyP0x4dF6ZMr2PTFlmgTEWcbQe0QRV4u7//p58vOkFJi6Rl580/A2yB2EkCbJxD
	 bCoxxTYoquJa0TLSJPqhx5fd912J1BE2gVnvFuwf351pOj1uWy3IJ323/tQd7NJGTC
	 t/llGTr8xtXnJFxZd2nFTk9KPcArpGfYb1BMRFrIVOum698quZQ0im6dH83y56BPWz
	 fUxLSIBdLKp+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C6D9757BF4;
	Sat, 26 Dec 2026 11:48:20 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/2] drm/exynos: fimd: Fix remove ordering and DPI bind
 error handling
Date: Sat, 26 Dec 2026 11:48:19 +0000
Message-Id: <20261226-drm-exynos-fimd-fixes-v1-0-0926487bf05e@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Nyw6CMBBFf4XM2ialFlr4FcOij6nWpKAtGAzh3
 x3FzU1O7muDgjligb7aIOMrljiNBPWpAncz4xVZ9MQguGhrIVrmc2K4vsepsBCTJ1mxMKe5xtC
 hbToL1H1k/BlUvQwHl8Xe0c3fsX8i43Ohw/mIgTUFmZtSinNfcSesU6hU0EbSc+Nbb87KcKmJA
 irvpUUhYdj3Dxj2ZLPFAAAA
X-Change-ID: 20261226-drm-exynos-fimd-fixes-c808ef9eb59b
To: sw0312.kim@samsung.com, krzk@kernel.org, simona@ffwll.ch, 
 airlied@gmail.com, inki.dae@samsung.com, alim.akhtar@samsung.com
Cc: linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285699; l=980;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=Qph1p+iaUN4ytSViRbC+wrne+ow3Rc+4C3SqfvmuP7E=;
 b=dJmG45M74Z01S/kVCsw5eiSBHMrbZ9H9ACMwmwuKSzqcMuK1QQ2v3tOkpulbBA7uZjwMYlEAH
 DK+xbpLq8iVAvsbV8fw/D2HXI5+kzWrTo78bgj/dIaFop8XT3KcsnIp
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

Two small generic fixes in exynos_drm_fimd.c, mirroring the companion
Exynos7 DECON fixes submitted separately:

1. Call component_del() before pm_runtime_disable() in fimd_remove().
2. Propagate exynos_dpi_bind() errors from fimd_bind() without
   prematurely calling exynos_dpi_remove() (preserving the probe-owned
   ctx->panel reference).

Testing:
- Compile-tested only on v7.4-rc7 (arm64 W=1 KCFLAGS=-Werror).
- Not runtime unbind or error-injection tested.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (2):
      drm/exynos: fimd: Fix teardown ordering in fimd_remove()
      drm/exynos: fimd: Check exynos_dpi_bind() return value

 drivers/gpu/drm/exynos/exynos_drm_fimd.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261226-drm-exynos-fimd-fixes-c808ef9eb59b

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


