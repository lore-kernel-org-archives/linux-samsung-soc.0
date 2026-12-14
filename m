Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253384;
	b=PqdgRWVEf2xvlx8i4xZorAGSDVi95db6R5qVxkn9EfhagBOPKJAjac35z7iSYcXNKcR3
	 hdabrqqxG21cA6x8YWzP2ZDoKeDyGOgmt1aXOOe4w1lNwlZZvLWa8AZey41n+t43A0Xyc
	 /qWJNrUK2FYZvKs+d8jz7aYFZr/avqcALswafsRZ18Gm6T3IO2vOMP3HPfWKedmepC/0k
	 KLCBhz9V3KPSprvrUk2b1cNomMjfgrDG8tfyBWCoFLdfUfjawcR+Sxohm7p3nQcOFdxpZ
	 t7pP6JeoLtqorHPvL8psZ9ZlvVU58xNfnZ9OupplK73rnHek4UzXs26BwFePfpR6pbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=7M02CweA3gzVtXX9zxgH3iiXfqfPFHvFU3RYxRUibW8=;
	b=w0ky2gL+KN1l69gadOZGpOdyKS8Xxs7igp9zKiMxdKOS9HgPTYMkiwPk83ie7Xfz/yfM
	 hrSabOC6bLZxrlpM23au8XkhVYHaWKTy4LzXtB3kW9YY1nWraO4G1C3kkCUDQRVmmYmnf
	 2KfjZEUofCLTaj+iQ0Ulqtvt3ybUAhxt5xC7YvjROiAA5fNiENXVsKIu3W8k7PussI4Fr
	 jWKTzMRtg29Dv3iuuEnmBjinDx+etzR+6aMsrZb9Y7vPGYHnUAuzTSSug+hB6GApeUpDP
	 BwwJjcYpvDq77rJ5yFCpKr5ytBCiVTLO8iA6YD9JGysYVE0A74kUMTzu9TLAlf3WHIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NFj/18YQ";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70256606A681
	for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 13:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70256606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NFj/18YQ
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04f61282dso16632865ad.1
        for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 05:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253377; x=1797858177; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7M02CweA3gzVtXX9zxgH3iiXfqfPFHvFU3RYxRUibW8=;
        b=NFj/18YQCYv1iCSQrn3g+iuw3g7i/gFKdIcHL3Gi1CBJyFoJ65fG9ISGQf7F6GhCLf
         PQH2Yhy1j1er/vq80UGmOiEnBHYNSnhBpi3zRxMexyOGopwIfWYfwV/cIIKFrZHjOn4M
         QQDul5D+MmgJdQlRUVDAbasZfkEM3fj5lzZRX30X8AgDCY0hPh8Ii+uMf9zol/UcwVR9
         KW1MmPFhmLaH0BjC2gWReOS+GatzwBjjBsK25lg39KW+2eAazIiFNQIUq6LbRWoJL84i
         0Yr98X7561PO+eoj4mFuyfr4Y47SbZTYTAEy4c6u7NG/MhvVSrZ7VR3mc+41VoVuAht2
         u7dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253377; x=1797858177;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7M02CweA3gzVtXX9zxgH3iiXfqfPFHvFU3RYxRUibW8=;
        b=NSBC5HAq1GoELWmuzCNqEAgeEweDYomzmdhX7G7YiYVdboGIuPI3xFR/rgqZo1YMxu
         VIzXuSdR04puVs3Li6EpoLf0KIjBWSI6FRtUBwElm0TQ0bKD0A2fe65txhdkzvroqTYv
         NPUek5uyfyUpBKAN9khLwSMO4WK+4mMCML6xkCnUMR+uF8v0sgiEWJGBloWbfc8tdSh0
         YQ34Flbm+JcdPu9lMaR6LXqAxJm31V4GGuamftq23dIZ2fKHS/aW2rioUNllGHL61xMn
         /w2/0JMVbsmgN1DcEK1msd3WitlsUDaCW48J9UJ1fgESpOblYBwz8tdl2kKaOl3dc8Tt
         1SGw==
X-Forwarded-Encrypted: i=1; AL+hErESEwoWT4j87fnyHX7el2soEEfTRoXNCy0Ul628D/cWa++9Vl1uFrhLK68npWzKi9xBdGhErO6gnxRj13O8vXpNlQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEN/YkCip1oK7g7z9mE5VyFLmaQe2YwsgkKqlxKZXNzV64Dg+cX
	T5irJaKHafU6RJR0zI3osmyRCTjeNKjFiyC/QiCGZGc1yzwuQc6tjHzQ
X-Gm-Gg: AZFdTZf1Louh/K8xSPpy4YtoyUsjy6KFeGDLBna42DrwkXpHyZE9SXfqL95s5dxRzAK
	gws5o5vNsCd99fC8kqCYAEjOZGCCmR62xK3ms8HIo97qkP66qsWKP/3FGFo5VwbiUKJ1mtMhWxA
	7OA/jy4TN9dOPYm2iSEFGrPnCjiKNu9BWipqmgTWkP07JaNoGK2qyIR1lhTQNO6P1RmfrbbuDll
	wGRvb27gAg33bBrJhK4MfI9F2X/uqr7kmKB4UlydPLcafqkKSoi8404Hwt4+8iLMi4vKHGIfdHB
	Af0VuDovObbnKlxfbfm9ugDfVgfRNFwL2t/4U0zt1Pne6V29zkBwr2y+Vw0xh5KPPdjbeD4VRe6
	IFKrETjembE5lrr9QbHwf6JaFZ5MpW6QoUuD+zhdNMwNBHix+7vOVXJKN7BJZQX5lBHjGw/G3GL
	u524Gf20UXkNSc5bBvXby4VIRICWqjndMJ7943TEPxRrQw+ioLyfy19NzyYvwtjhwJYznDDWalU
	c2Ve8Z5emHjLW1+uzgwpoCu0/1DvXo0fmtdp7qpfGD5rU7LWV09TkOJoVZTem2GYV6EvMasOZtn
	T6mht143zUfr9jbxKHML9Dm8n8g=
X-Received: by 2002:a17:903:3da6:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f4a92da396mr38187265ad.38.1797253376479;
        Mon, 14 Dec 2026 05:02:56 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:02:56 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Subject: [PATCH 0/6] scsi: ufs: exynos: Fix ExynosAutoV9 link setup and
 clock gating
Date: Mon, 14 Dec 2026 22:02:45 +0900
Message-Id: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAPXoH2sC/yXMMQ6DMAxA0asgz7XkBIREr1J1CGDAHZIqThAIc
 XdCO77h/wOUo7DCszog8ioqwReYRwXD4vzMKGMxWLKtsaZB3nYf1OUU1g7zpLgETUi1Y6oNNZY
 6KO038iTb7/t6/625//CQ7hmc5wUqobJ5eQAAAA==
X-Change-ID: 20261214-exynosautov9-ufs-host-03ae03104209
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Bart Van Assche <bvanassche@acm.org>, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0

On ExynosAutoV9, five local DME writes fail during boot. The first
link startup also skips PCS programming because the driver has yet
to read the lane counts. At shutdown, accessing HCI_CLKSTOP_CTRL
after the core clock stops can hang the system.

Program the UniPro clock period over APB and skip the unsupported
RX sync mask sequence. Read the lane counts before PCS setup and
use the standard RX selectors. Gate and ungate the internal HCI
clocks while the core clock is running.

Track PHY initialization and power references separately in the
Exynos host driver. Serialize reference changes during suspend and
link recovery, and protect the PCS override across all lanes.

---
Chanho Park (6):
      scsi: ufs: exynos: Program the Auto v9 UniPro clock period via APB
      scsi: ufs: exynos: Read lane counts before Auto v9 PCS setup
      scsi: ufs: exynos: Skip RX sync mask programming on Auto v9
      scsi: ufs: exynos: Gate Auto v9 HCI clocks while the core clock runs
      scsi: ufs: exynos: Track the PHY references held by each host
      scsi: ufs: exynos: Fix Auto v9 PCS lane programming

 drivers/ufs/host/ufs-exynos.c | 285 ++++++++++++++++++++++++++++++------------
 drivers/ufs/host/ufs-exynos.h |   8 ++
 2 files changed, 212 insertions(+), 81 deletions(-)
---
base-commit: 4ff20abe28d65a0c52f0b280008fcfb93c3ee2b2
change-id: 20261214-exynosautov9-ufs-host-03ae03104209

Best regards,
--  
Chanho Park <parkch98@gmail.com>

