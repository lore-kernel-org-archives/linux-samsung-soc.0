Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815746;
	b=ffjnGAz2FbtBvZXjWQ9bpmks7iphzDerqk+KJWWBxvTYQsRZAeAOCTuGv60fmWtAOswK
	 BOs5pHaCIQ5YzjeVmBXbwCfgAUWQYoedUeC1WiqbI3MGe4dwZ9CUR1ALX+Zxa8vgNxT5/
	 i5R5kC7sC3LjJNwqgVhxy6rkDNJ97WjuCwydj4iOWJCbuFga3nLamUfEIJjddEq+RQuV8
	 lVyPn29J3jUFnadsXvwtF0Sc/YWyqUW72mmOBfuo+peNH6z3r+0v5YxxK0ctjhbEFW6w8
	 dfolaeO9JdcButc8dX20ZxQ8xM/F2cbnEpa+KSGXWBgYEyFNgmtEuW7W+MR0T2r9ogw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=WG/aMCcWqT+T1EHEeQRCGz6X3diMTJLEqrAqX+4l0/E=;
	b=ZGSIBsoYXMD32ZMnrzDMZsyVb4mSuQ2QfuJhww3bQFrbwvY+PsW7+7E7BbeCz44jaF1r
	 IxcRA1KP+Hc5t5l8t3bC4ib+d96gtaNAgRjrAF2Mira/UO8heGwYf3H5SgD3aQ02oOQjh
	 Ad84Pol7YDxNPVndWvY0rJxhlarGtcoeRvO/4r6EXi00Oz/QBGzjyZGtyQWE391qi42PD
	 CazDoxSQ7++7YNB+5Pv/DiKHSX38CdU6WUFurBt9VhjgkwjAfrJfhFFwOfpItotIFEjmD
	 5Egko2go1CX8XMgPE6ZuNyAHAQspzwtdC6h5PlYKdttmNbCZ67zHmIrN2PnbJ1ifldA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w6abY2YM;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587EB606A336
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 11:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 587EB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w6abY2YM
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c530a7692bcso96968466b.2
        for <linux-samsung-soc@vger.kernel.org>; Wed, 09 Dec 2026 03:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815745; x=1797420545; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WG/aMCcWqT+T1EHEeQRCGz6X3diMTJLEqrAqX+4l0/E=;
        b=w6abY2YM7pk4JONv6f7wHjGamEr8E4s2kkwuu3R1NLt17Jz4SQZWTDAwOX5nBBTX6K
         eN6g/esA0bFiSXp6Iq/+uyVshu0i80zcr04tGtwrjo2jTFrm/afF94GM6iu2EqNE2Hf8
         GrAkAT/jyJutzwQsjADd9RtSeW6LqACdUB3TnRE3hbz2kwYLCLmVGCl9wjO7harod1Lj
         mJJnwqMUYzwVOKtpFQpMuOTyvQ7LC48AGJ/+8S9k3pjQ6mzQEvXhUS7Q01KQ15mLoeK/
         3ctohVTayOvy5uqkjnziKM+i6m0jFQ0pdcAaQ03RYe8bXhRj0Ji6VYC905S4/l5I+8OT
         wnDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815745; x=1797420545;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WG/aMCcWqT+T1EHEeQRCGz6X3diMTJLEqrAqX+4l0/E=;
        b=xtorkDz9pr2gyqEMZ7NPT8c8Mb0Ai7WIDGaQ0FfsuOBg3iSRQ4snmGifKenB4XV7W3
         NODkfCLIRjJoJ2fbDCdYvsN1NxOqiZH+lw1q/FqIhwIBKUZ6apta/4IRjyQdzA+K5EHo
         HZUDePvQGGg9fABY0YJw975vCYwXcmR5O5AQ+C2ujwtpdRkv9nVk5f0yjDlzlWr4Hld0
         3KJj/sCzYiSdFVQfraSmcTZX1pU4v6YfaruLkKqeMX4BrDIW2HS2FcTuHPXrHaXN8tVz
         Qb2B14WICl/pKMs+tlqB8aVG208E3xOulcdORe0JaV9p+s/bKz4qfjhLOaRN4YvR6y2e
         7sOA==
X-Forwarded-Encrypted: i=1; AL+hErGZdsF3aQBbNzhcr2DTrARFPlTwwOHh2GMhsbL0i+FM1VoAWh02V8V0RSuJxDRdwNOnwsmx/jhDPFOvEaTz3WYdhA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGN49vFLp9mlo771puZChUhh2Ezmd20xJfBJ4eGqNWJwE7PfCVa
	3D0a3OMeIcBcTHPSJ02ykZSZ5idveBDB0zYl0oro1p9EBUp03kG/kNNQAdsfQQNX6SE=
X-Gm-Gg: AZFdTZf4NNZmE06tLUVEAVJTkNznkl0mvveQ9Xi7LBvwVtkDU/xoqZnR2dslUdDg7f4
	1s/xG1Y6N+Z4ARxpfPEpRWLdKkDVnd2G4adtO91SZEoPWDeaMVcRAVqPs/7AMuuSDa6tw8zfq90
	sNQVO4moWtpCCQzrp2QaRMYIZZ+JPODlc/t3VY0sfWLxucz446Z1BGhq8lDnfg2Dw8BBKMb+lMa
	dyHSmwD9NcnTwnKbBtXt3l3r0V4dKWGnAT3uBsyljZbx7zc5CsRvDXYi03uF6FfFg7prscY+pLd
	pRP8KTVpnDrEz4louCI7hBnsAmXBaIicXrvH+Pe0OYuJ4x0J42OknktPb1A9BfIpETtDJvtM+uc
	U6n+pHRSil1P/yqoYR7t+yJ+nqundH/o1t88BkWGQjcUNxzKvrOGyKVllNe8oK528P4ZNhGXdKq
	tVKUHFuOy0/BLZPnuocdHam8WXWUo6uxB+KVgODnjIkhaEDx+uWlC6ZSPrO97ENn/sFv1q2NltQ
	gxTkImBEBBYIygXM3rSZP/nPHIoGCa8PHYLfLY/bUS9EdKyA7PLHcNG7kiiFwC2wWBtuffqntf2
	L1RtRJaNeM1+RIS70EZZQVowg0pvcTjXDQmWE8MvGA2CPJ9W7LR8AD0NtMbOwWNsnyr8LVcp839
	X5FokH7z7aYCJ0ulG3w==
X-Received: by 2002:a17:907:9304:b0:c50:c04d:cbb3 with SMTP id a640c23a62f3a-c55956a928cmr205278166b.0.1796815744839;
        Wed, 09 Dec 2026 03:29:04 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm70635066b.20.2026.12.09.03.29.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:29:04 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v3 0/2] phy: exynos5-usbdrd: gs101 PIPE3 init fixes
Date: Wed, 09 Dec 2026 11:29:02 +0000
Message-Id: <20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAH47GWsC/42NQQrCMBBFr1KydiSTxFpdeQ9xkcakDUhSkhosp
 Xd32pVuxM3A+/DezCzb5G1m52pmyRaffQwEclcx0+vQWfB3Yia4qBHxBF1GjvDMLQz9BJHkMOq
 RLFDKmMahclxwRv6QrPOvrX29Efc+jzFN26uC6/pPtSAgtE4a1dIVjb08fNAp7mPq2Jot4iMl5
 K+UAA5S1uj0wR0PSn6llmV5AzHW3NcOAQAA
X-Change-ID: 20261119-gs101-usb-phy-orientation-44cc8f14f020
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 RD Babiera <rdbabiera@google.com>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, phone-devel@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.14.3

Hi,

This series contains two fixes for the USB 3.1 PIPE3 PHY initialization
on Google Tensor gs101:

1. Re-initialize the PIPE3 PHY from the Type-C orientation switch
   callback when the orientation changes while the PHY is already
   initialized. When a cable is connected during boot, the PHY can be
   initialized before the TCPC reports the orientation, and DWC3 runtime
   PM is forbidden by default. Without re-initializing, the SuperSpeed
   lanes stay programmed for the wrong orientation and the link comes up
   in high-speed only.

2. Apply the existing gs101_tunes_pipe3_postlock[] table once the PLL
   and CDR have locked. It disables the high-speed RX squelch detector
   in P3 / U3 to save power while the link is suspended. The table was
   added in commit 32267c29bc7d ("phy: exynos5-usbdrd: support Exynos
   USBDRD 3.1 combo phy (HS & SS)") but never applied.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v3:
- rebase onto next-20261208
- collect tags
- Link to v2: https://lore.kernel.org/r/20261123-gs101-usb-phy-orientation-v2-0-3361fa5f7543@linaro.org

Changes in v2:
- Add patch 2 to apply the existing gs101 postlock tuning table
  (PTS_PIPE3_POSTLOCK).
- Patch 1 is unchanged from v1.
- Link to v1: https://lore.kernel.org/r/20261119-gs101-usb-phy-orientation-v1-1-bf3c4bbf328e@linaro.org

---
André Draszik (2):
      phy: exynos5-usbdrd: gs101: re-init PIPE3 on orientation change
      phy: exynos5-usbdrd: apply gs101 postlock tuning

 drivers/phy/samsung/phy-exynos5-usbdrd.c | 63 ++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 3 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261119-gs101-usb-phy-orientation-44cc8f14f020

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

