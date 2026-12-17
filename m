Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504958;
	b=coOwffTpTNNlOrbDzIkF3L/93UkrpgNl6pWG0xbv3nxBex0I6roDBPTGZe8aOYHBXP93
	 AuNd1XUPqqdk6W9qFE0RnRz1own77n8sCJoO/Q+sq1XV9+iwMNtQWEtRpmF/gGFdGtzW1
	 EK8QhKOMWbiwttmCmwW5Dc1O1DNaxxO2+8JXUwq9t4Lunnvplln/MkfdXjdECaSnWvIU8
	 Ak1uB/AHKJ9KwtrsB4TwKwkHvrNOGZPqIO4s/qSAYA31+IoUN/Ifvl+ohzvZEn7nyI/TV
	 qHqCqfIaGKy4jXDQTiM06hCEYuXN3VP1hibQ8H6vlmLMgtE3ZswaD3JG8Y99Qh4AykA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=GopvQivV7aXkwiCw3A4lOUJsH0ptSWt4rM7+IoyYEjQ=;
	b=ifxWD/j00em1Dt6eclvxkvrGlxodAffE6yaLA2kbpfiO+co8xDFoudNs0hTO0h9Kqv0Z
	 i3+IjPGVqlQ9tHRa0ZV3d6vBP/5RjpXEdk3nNTkrpD1O6AyXaem9wIRCkyplGg15JCxhn
	 9Eu0FlvaGcxmhYNwHhwV+lOUXuWiEBPhw55/3vBPMhCD4DgvNUduemxtiVkHEpD2sCTXO
	 L5+4IZ5ES5gVcwHezUoUrcz3+FAVdMZXmyFcjtznQxrDtaM31ZQ+kvJSzRHEmAaA9HW1w
	 DcPBG1i2Go1B3S8s5TwTgzkoBk0Rt9jr2ITrBDH0GyQl86+jI+cRqtf71sM8SihsaDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FlIlTm9M;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58CA606A32D
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 10:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B58CA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FlIlTm9M
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so686968a12.0
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 02:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797504956; x=1798109756; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GopvQivV7aXkwiCw3A4lOUJsH0ptSWt4rM7+IoyYEjQ=;
        b=FlIlTm9MRXi6MYzZB0+v+EJprhMDrFpyQZoQmGgl7saUpzakZRYGlYlsUUre3LUvUy
         PFKO7It6kDkjlA+Tz3arGQIVTZpI9lUW4JM13PS5xAKYtI7DXEb53FiUkLlz7V720eOP
         XTLPDWlaMcZohaWtFwQFSR8S3x06WZu2v8qUpT+0978HDG1yHBo3AqCUB+l7ZeU60JaA
         BgDlkfksl4nPkL9nDCVb0V0x6X2QqqX8HfYJIszh90yE4JbljswF43n/FuPxT/iuE+u4
         FZjgmJZJ8TpcZNOaYp8BbrkmAxxHnknyhjqd41619pL2ZqfHatjVnKtfWxkmAelsj8QE
         Vxtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504956; x=1798109756;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GopvQivV7aXkwiCw3A4lOUJsH0ptSWt4rM7+IoyYEjQ=;
        b=ldsZheTTA7McK1AtSv4vWUiysQepgCjTSPKsrU3gkUvn9luCpwU/bJrxxADHGrWZXS
         EWbFSTg5ZCVFhwDU1M6BWgDTlLvoLDU4qn/ncg38M1nxtVegJO/rTWKx/+mqnKrDHnUU
         j9wbrjrLEO611tNA9Nv96fDOXuUH0X23RwAtMZgdbS6ilMVRhNV5Gz5xQtCD5QuIHqA0
         NXAfmOlbMEPtQ7hq/hz9RwvgjzgDegtvE57Cf39qVVWJwYilbwnfL8Ilv+/75PTx8jsQ
         EnizqcF8J49J+rBUZutE+jHiVzZZN7ozbiW90hOR5EEHsPZKrP/zUnz1TVq+6PG3hRqD
         XMZA==
X-Forwarded-Encrypted: i=1; AL+hErHWXw2fyoUM2AtqAF6+4Fic2JWioDbkadLZKS7DxmTCykURD9/riSna3DLlSP6v3EqIkdxgN/OPtSvR84e+fYT5zg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF7XhzJ6Q2ax+U88zAyVMEj+/neR2W6W2nND0WMOF8eXtK+p9Dx
	9iEBDG6jWu/M9GSjsxyxKJeRpOi7jsldLhQKze7GFzFhxE1fyxHYByAfIReFAgAzMtI=
X-Gm-Gg: AZFdTZcRe/8VmhrT+YNVHto7TQL/3jIWzBB03zJDG369xzcL9RKUDDAeKwdHm4B1cIH
	8moIC3VMDskAYwCIaRdPLqjsxA2GgL3abHb5q9bb5wveY+ZkmlclK73cLXkUzvBX+Q1Pva7nN5x
	jYamhxSAzbsSPAy7PIqDb1VIHHywS/vTxEjEYdHQ7DfjTm6HvET7M3wGV7y5bCJGfqpBRsKO/zg
	qW1ry+w1lijaqjSONUfxNMYNk/UwKH0Etss9Yn/vkfjM70iCJaW6NnFoiYd/wnEkv2Q2V+mBa6J
	/LalQRV6BV1T/lgUuJMtU5FIB4/54muW+83lRnJPLXH6unGuU+5tmhRpnmG6cc4FcfoTSEeIifw
	XS95fTXJnbUC/YY6L2R8t9dJ+c9nKXK8DHj+gs66sccObo1s+oN4UNvPJEY/YvtcaLmmBUuxjK9
	eyHEKi15zBogILNC8cmXX1KQD7uXuQnbBpI87mbcNtJs5HbCfk0ErgA4n4RFdv4NG6mJ3+yMhCT
	oSI837oiJa9I7NGbJwddGW7MZZhvKWrr5bsQ1+tTEPiVFfZ6YeO6xZLRXaYQQEMEHFKSfqm2cN8
	LW0oexLeRrMLHkqcS1qYLAXIPCyrexvWgXlfqxaGTYTESgAclcan0VAThPAgt6UD/o+yTCWcLWp
	aDyTqUubdcCxjaH9aMnxFYZb4RduQxIf0t8krxWo=
X-Received: by 2002:a05:6402:5d3:b0:6c7:56ba:4bae with SMTP id 4fb4d7f45d1cf-6cb354834d8mr850029a12.29.1797504956020;
        Thu, 17 Dec 2026 02:55:56 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb28ec5868sm559422a12.11.2026.12.17.02.55.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:55:55 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v3 0/2] mfd: sec: regmap cache fixes for s2mpg1x
Date: Thu, 17 Dec 2026 10:55:46 +0000
Message-Id: <20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIALK/I2sC/3WMQQ7CIBBFr9LM2jF0VIiuvIfpAmFoJ9HSgCGah
 ruL3bt8/+e9FTIn4QyXboXERbLEucFh14Gb7Dwyim8MpEj31GvM7NC65YlB3pzRmPNds/LuxB6
 atCTejubchsaT5FdMn61f6Lf+TRVChTqQ8vroORh7fchsU9zHNMJQa/0C2JCMba0AAAA=
X-Change-ID: 20261216-sec-acpm-fixes-779b6e0dc5ed
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Fix two regmap cache issues in the Samsung S2MPG10/S2MPG11 ACPM MFD
driver found while developing the S2MPG10/S2MPG11 power meter driver:

  * Mark METER_CTRL2 as volatile so regmap does not cache the
    self-clearing ASYNC_RD and ONESHOT_RD bits.
  * Switch all seven s2mpg1x regmaps from REGCACHE_FLAT to
    REGCACHE_FLAT_S (and drop .num_reg_defaults_raw) so failed ACPM
    writes invalidate the cached entry instead of poisoning it, and
    unreadable register gaps return -ENOENT instead of warning and
    returning 0 in debugfs.

Both patches carry Fixes: tags and Cc: stable@vger.kernel.org.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v3:
- Collect Reviewed-by (Peter Griffin) on both patches.
- mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps: qualify Cc: stable
  with `# v6.19+`, since REGCACHE_FLAT_S was introduced in v6.19 while
  S2MPG10 support dates back to v6.16 (Sashiko).
- Link to v2: https://lore.kernel.org/r/20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org

Changes in v2:
- Split out from v1 of the S2MPG10/S2MPG11 power meter series into a
  standalone MFD fix series.
- Add patch switching all seven s2mpg1x regmaps to REGCACHE_FLAT_S and
  dropping .num_reg_defaults_raw.
- Link to v1: https://lore.kernel.org/r/20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org

---
André Draszik (2):
      mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
      mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps

 drivers/mfd/sec-acpm.c | 39 +++++++++++++++++++++------------------
 1 file changed, 21 insertions(+), 18 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-sec-acpm-fixes-779b6e0dc5ed

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

