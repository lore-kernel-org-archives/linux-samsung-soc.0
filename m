Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430638;
	b=CgsXdvFmlf3Q11Jibk/A/6bRulFzrakmCML8RjxuhqGxEiINWG0sLtjk4flyafXfLwUq
	 wRKoEsp7hD2JOxt1FSkiwU0LKM2c2bV51JR2ctS9R3L0E0ZPUxAduGZqL66Wwy7iaIDgg
	 LEHlcO1nt0fdWJQxQeOfjc5uIttnZiuxjdkdU/WbZm9LbyLKtV0mBo8r2gdc174v4QxCs
	 8AggnbOJRL56vdBQ9tUVNAIKYSqPSVcuzfTWVtkuecGq3kJtz6nvbtAqFAzGpQCN7wK74
	 eMjAiefUHkI1IqmpqbcMZsVLiEMbG6aOCLAQX7hzlneI3uQoegt/2sSinHhap/bgb/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=tTFxPRlNN52I2Y5awgDILhf1icXIFxjKp/t2SOSnjtc=;
	b=cLcBDIXuKvyBRt8GjgyhL+Y1kRTHsanHDDoaBzw7XYamUiH5R1G7npbUzviqFlBs3Ju0
	 5tGhUDKeU/VWCRfgrBl9zZoZlSjMrRK/6m2WfAImafFrbPQxNKBHt0jiT29s19fZAFwEh
	 MrpqdYbTKCBMkC4OKjy/FBRGoyTRQkK+hNguejYtkW2JCd61ob4peK/JedN2w2efqGULd
	 Xuh9BU8hXRV0YmM9umOT7+3QSd61QPBDlJahGrDwjQ+cf1SUPWi/SuVmyDrX0ORy4LjcC
	 ZACeXKf45lrygeXElYUkaX56dW3eP7tKjgidRruks2TeRoAQJRf5L0gLSZQy35OVuOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cC29fqfm;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA5F606A32E
	for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 14:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA5F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cC29fqfm
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55abbe80d3so184053766b.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 06:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797430636; x=1798035436; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tTFxPRlNN52I2Y5awgDILhf1icXIFxjKp/t2SOSnjtc=;
        b=cC29fqfmumLspWi5MdWo7gkRl9YTFatmwhq6QSycamxO8PbgzQ0Em4TX9KIPt7jF0q
         ydHW1UxM8OaLO87tbAONptwbTuVRf6/26of1w3MW9V1qJ9Q8Q0MNW6fwYoFboEyY92Rb
         /hRqs8bj3HSAY6F8OQIYKxqmSw81hxodqdRBiyZHTp0oQYLbeyGe0mnOW0qpYE9K1icZ
         C3/RXMDw7b+S6BAge6D49A22F99w2rg7sNqCG0v03uqnAPVxtqMywDHo6IhGhixRO2At
         WvpNygeHYcDwdj827xrYEYS88CAqu3H2vXgHn8gq8KIDlJmltHCrwCsfMImRtlbxAIUB
         4Cjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430636; x=1798035436;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tTFxPRlNN52I2Y5awgDILhf1icXIFxjKp/t2SOSnjtc=;
        b=novvlNfsooyA51hxA5gpFTf3FaoOovlk3Mk+XEHLcTPRHkj/bm/9SLxJ9kP0xNXZLM
         YRSoZIS6D2dPHNDcVnZcFiN6REgWe/zeR636fyEaaksiaowd4Q1BKMLgSpPDqdoCft0V
         CuepMsjjk4rBs2PU9mON5RihOe2pwFnHjpjmmHjH57TCkDi78s/6wKRRUt0TwgESSYSg
         5G75Y0wKUaNI0psArzUFUo6rs/hud4o6UBr1vleESvW8SwqEsQ2DLI6IFTRkfXCipigy
         0SmChq+Sg2ZNKMP0KtZlK8KcJaukJvGJ/VcFKEoM13A1mjcrAf7QGokxD0lUWKTzIqpW
         R0xA==
X-Forwarded-Encrypted: i=1; AL+hErGfUZigkQShLEGt7KtPZN9TEpklqPhTGSEIEav4XgOGJjpeyiM+dNZ38kVaI4ysnFVkBZ//p3kzB6kXT0vxYNd2BA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG2akI6XYZxSH/iHl9Zdj0foUqqZQO3S27lAgin8SAzw4f2ck+Y
	kv71t6ud1lnbqEWmHx9x26b1NPSQmf9WzvLAWuSN5ivWHe/kUO6WtHphmHT9nje1VKCr0J7Os60
	4JFKsy7I=
X-Gm-Gg: AZFdTZcpExc6nahJ4vQrUy7QQHaDxEPZFVepmTw2hkgPQ4lDkxp3JlqJpuEXIOWf53p
	moN6Ohin3D3qMSyD17nyF6nmDKSrKwXE7ajl/Hoi44GOJ6Pz6GpsJboMSuXOaS+zWcnD32ns8Tl
	t5tD4vmN/c/+3jEU3o9N7bqabDF4ZZw8CvzoE4CAnjuGihPvXnIubMRwU72WD8q2IQSmg88RYvc
	bnOLYGjVb1VwYko0nT6SV1Dl3L3uJ7b6wzQdoWkUiXXYpjSnu5NI6J9g3AjsDLDRToylkbkdh2D
	QVnVOaAYW7jb6k5sgiD33QYGezwj8MD5ZwLJgLrPYThoRa6YCKMy3IzwnnVaPFrv+z/2tHnICB6
	7Lu8ouS0tW0st0awDNyDf+1eewlf3D0Ly0iNlX3gB8uVu50OEJbUYBeZDkWO81ga+oFqNo2XghB
	8YYIccSu8MQyx4PE/fpMNbwhwctycY1o5c+ipbYfvf3GsP+t3fFjZIRNPQ7VWEUadc0XHD+bSE9
	sUSiVcr0Nok2Q6dMBZKiclJ5LAIXutYq+vBcdcLfdk9ESWHTO4nocEaC2zg5XdPxpLGAGYm9dAd
	upLOgW2Fx1sSpb2GV6e717ln2sjaHmGh9n9KkspyfjSQqNgTSC0RqCZ/CmjqREjkNHckZUqSPka
	AVdhFejG0ZpmKtkfPdb6SZuTC+JISARGqaerV0i4=
X-Received: by 2002:a17:907:9603:b0:c54:db09:c7c6 with SMTP id a640c23a62f3a-c566e4ef2dcmr293281266b.9.1797430636075;
        Wed, 16 Dec 2026 06:17:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm85262166b.61.2026.12.16.06.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:17:15 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v2 0/2] mfd: sec: regmap cache fixes for s2mpg1x
Date: Wed, 16 Dec 2026 14:16:59 +0000
Message-Id: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAFudImsC/x3LSwqAMAxF0a1IxgZqwRbdijjQ9qkZ+KEBEYp7t
 zg8XG4mRRIo9VWmhFtUzqPA1hWFbTpWsMRissa6xjaOFYGncO28yANl77vZwcTQIlKZroQ/lGc
 Y3/cDfoH/vmAAAAA=
X-Change-ID: 20261216-sec-acpm-fixes-779b6e0dc5ed
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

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

