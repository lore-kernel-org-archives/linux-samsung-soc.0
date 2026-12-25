Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216871;
	b=UVaSplwDQN1zFNN/wBCdk9Pp2bFPzeLHRZM8wx5OpobkYrM6tRBM6u9AiRpe62qIwtj7
	 OOTgXLLS/EFGuFx5y93ADaULKfVVjqkXoazpD+ikZneWruezMP7wgWBmxoWcIII4N8pz0
	 BtBo4/KD4GckIRtqOSueryFSBN+u8M2O653hSRlS/sg/XfUKgpISbqL3DY75g+w9iMPh6
	 CTHyaGYGV30CTD5ockXV5btWqUuIRrKp9/p4u3PxZFpSYqzfvjdAlMyfkGNu3uRyHCtiB
	 gFx6eVxKXSEXyWh1Emn1o+EP2rNloz+cAosj0ggSyInRFU+0rHFmBs4beD78bRx4fiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Trud8nOS9+71uXnP5LLp68AuyKhsfqqqdEQygtRqQ2w=;
	b=vgYWHBRWaO2XLOqnof01G9wbd/UYJSQ8G41FIm+XRFP6tb8eS+MivfRoIUBPOMxrGhT1
	 UU2ZUdmY6rMHvfYPftR/KZK+IsV1jpjjasJp+TI+4Uy1IJ4jYXB7VHR7bnCaoekHe0VuP
	 SJxBmif6YGVwGeqehKxDxmEk4Arz69xI/gpmz7pYgSJo/STR1R0UFx9b4Ca2nKZrp6ne2
	 wRVc91zytahQ53F57HLnCxKp2eyMsaexDZCRhW3Rlzo4rJAObHfnt1/WVs5Hz2svpkcRg
	 +GSk4w+ys8p6DxA9hAVbkobF1ytD1iQrqxVPpFJaFl7kbDsn0+rhmLWdBFozAiUAKXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdmZ9aMZ;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7330606A324
	for <linux-samsung-soc@vger.kernel.org>; Fri, 25 Dec 2026 16:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7330606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdmZ9aMZ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-49d05d51553so25873685e9.2
        for <linux-samsung-soc@vger.kernel.org>; Fri, 25 Dec 2026 08:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798216869; x=1798821669; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Trud8nOS9+71uXnP5LLp68AuyKhsfqqqdEQygtRqQ2w=;
        b=FdmZ9aMZPrDWuWwrbuO5MG4tE2IVavfNzc19UQt0KSjRj8eNgQzu0keR2C3VgrjAy6
         icBiiFnxYERFYkG1S27dgUahnQj4TDB49ntz+KW+kiDQcSryOu3S5LRorAIyPJs/50qe
         FxtX+k7BXifndGc+tO8uycrP7qQZmWmVGSU9x2UQpeSOrd64+gs+EOAKyQrjXcn4LzUi
         LiCgCAPXSzoQRaRw+nGS6vgcLNpPpd0SFHk7J7vb77uP/hDVhqvTjyQ86QvPDl8rxDRW
         WoqnzIzORKXxF3kPJp79FpDmBxD+Kamaw22FCvvTj0Au4C0fQSRh1jLFgwa6UKB7hEBl
         3/tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216869; x=1798821669;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Trud8nOS9+71uXnP5LLp68AuyKhsfqqqdEQygtRqQ2w=;
        b=E6CuJ9+FIbSt4IJyGRRb1Wm2NpMsgoAAP2QT3UzfCiw3o3b/zVlHaST/7iPbXfRENN
         zJA8MuX0mkqxJAgvpn6OQ0zbrFAP2sFpzUHPI3AQw0nz+2EvA8RKBQHVEIew7d3KxKz5
         EL8tRjrni8n+fHrogVDvNJFuB41fM8Bj/tJPjePDcs2zkv2Kx+TDIF56Eql00MzSUxS7
         YM+QjB8P0pYDyht9wYpWvDXTRHw25/ysKTNEGqX+LzJor6RdJhW/Fpg4CTH0cly1N3Z6
         2xxJ0dxVaEE6szeywYo3c7DpXQ5521I/ZnFb6YLI5o8DyxJDTW2aDIjVXTf7nBdQBHvq
         Mu0g==
X-Forwarded-Encrypted: i=1; AL+hErGLpJGvP7ApLCBPzqoMrnmp2We1znjncAJZ4EEdUjQD/drZlDE+KQZEQhxrJMubH2UCAe6T1J5PmN9HtKtXroRxEA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF5WWLbXBUOdaFkC+3Tjnx6IJsfBWHmfljMRluNvDeSe25zcEjp
	fY44qdD4Q7/dtYFxRd49KDYRrZqx6djfT2vxNVrvEYdZaLWvgW8v6w/o
X-Gm-Gg: AZFdTZc+zp8nSKDCnyGxoC7z3MUVDV04fh8TZLlgqvd6LhSb5KUfW4mSbVuGHVnz1+9
	B9dm0YBrMDepSkq85CaY8HH8aqEqHsXefsNS8kuRjkhFiZ9oxbtllxrkh34seaaorjDAP109EVq
	U5UTaK7H647FBmF5vUnRl7YlBu7395bUO+VEKuFhdg97kZtGcj8QzFSOoH+ecCwThy2ngwIX9wR
	+P+Ee/ZmnA2qRLSmySuZ1Y+4r1RCGvAE0bHvylZEhjzYhJxUW84R2zin6lGO+54IB89pXazROsV
	gJwsS+YiikK+Rvs2o4SNJYgx2jDLeu2q81jOoWzaGcsZTfWnF/eZtYkvWpcBWmCkS2SqJ+D4kWz
	8/zRJ5gaU78wT6lYhxUTjc3M4mDRGL0bIm1XY7LaqVEYbnESeeGHLT27XDcp9kPLU2f/QAoZsLm
	gJ997AAIJiRzUH7q70MQFsKBAtRg1XYR2sVAs/DDETpxS5ykTEWz1HA/OH4gk4UTHXK6/zND7Cy
	vUUSwJdj9YKC+rooqyWeJRb/XkKvetMHkP60dGYeX9Y4jkPexj++EA5zccrGc4NO3H+agnD54wX
	5YOFFvTUOQqHyrgYpaI0E/l0XeXsvBhY6JK6VVY=
X-Received: by 2002:a05:600c:8b17:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bdcf8e8992mr210509415e9.35.1798216868837;
        Fri, 25 Dec 2026 08:41:08 -0800 (PST)
Received: from fedora ([2a02:587:201e:ce00:efa8:cae3:b27d:ee5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm256423005e9.0.2026.12.25.08.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:41:08 -0800 (PST)
From: George Karagounis <taterraster@gmail.com>
X-Google-Original-From: George Karagounis <mail@taterr.org>
To: dri-devel@lists.freedesktop.org,
	inki.dae@samsung.com,
	lyude.paul@maintainer.cc
Cc: nouveau@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org,
	airlied@gmail.com,
	simona@ffwll.ch,
	mail@taterr.org
Subject: [PATCH 0/2] drm: Replace deprecated create_singlethread_workqueue
Date: Fri, 25 Dec 2026 18:40:01 +0200
Message-ID: <20261225164003.53845-1-mail@taterr.org>
X-Mailer: git-send-email 2.56.1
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

Hi maintainers,

This series replaces the deprecated create_singlethread_workqueue()
with alloc_ordered_workqueue() in the exynos and nouveau DRM drivers.

Both workqueues handle event driven work (userspace ioctls and display
hotplug IRQs) and are not part of the memory reclaim path, so flags=0
is used.

Best regards,
George

George Karagounis (2):
  drm/exynos: Replace create_singlethread_workqueue with
    alloc_ordered_workqueue
  drm/nouveau: Replace create_singlethread_workqueue with
    alloc_ordered_workqueue

 drivers/gpu/drm/exynos/exynos_drm_g2d.c         | 2 +-
 drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

-- 
2.56.1

