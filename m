Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252861;
	b=dtL623LlUiLBNJFLRMTUMTJFdAfGcgve1n2q/Rr8uXRUBmTBRg3RxBp5ql9fGkyVdCT5
	 gMj6BbOMMBWF/S5vi+G8w1Iop7RJygSUNuUT8Vs3scxZI3CEMgO8nZipRa94hcK3imRnV
	 hZY+wSAM14VSCILnPMXfDXLJcNOyOIFmn8Y1/PoC+EZKnMFtZWJGUp40Mi2qLv9rXVpDf
	 VQxRaUs1ZGZ6UmyUWxk3NzQt4vCrB3nUw8Lwd3nIouqUcEEePYouZMK4tV/8U0gbrGU/U
	 Ag9UcwiK6PojoXYxmpx6R3ePYL3o96eva+Pt92TUu1jFuJa8XHGrbtSLMDN0lDNWgPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=n7sI5eKa13Ra+Aga6wtEFc/CWxCo3dD7Hyepwmv11a8=;
	b=TB2pZ/EJSA3emZV6JsCPF+L/1rxy/ud+7o0Jc7xPCzufAXBksq/lCKFc2cwvnY4GytJ3
	 4bJ6dVEvuSa5EEK8cEuFDTct8hfTmCYCtyOi1G0o33dQWF6oWsJ4cWllIg8lFYgEKH3Ky
	 +9P5FaxeFYMzYV4MpzLPcxv+h3RRW0j1tZusvKGZVKm7Lgc/ReMWmdNyuCP5NyS9FZvLV
	 f2j1uKqljxHz0coJUNFCVf47fbA07QSSTu9Kr74PB6lxGnuCwby5eMv++aFCQbGCIzFek
	 Y/JbZ2+cpOdrlgF4IJOVjyFFkzDnJl19J0q7X1a4SKLdAseMfJ1yLNpm8s4aOyyIcNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jxZtH8Pt;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C16606A329
	for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 12:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C16606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jxZtH8Pt
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso2000888b3a.0
        for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 04:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252860; x=1797857660; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n7sI5eKa13Ra+Aga6wtEFc/CWxCo3dD7Hyepwmv11a8=;
        b=jxZtH8PtEjG5MM4/WvqvXn/PH7jtbWv64Ie3keacuro+HrTxhDh0F7f0NuI7Kx8Xzm
         fUGEJZOF0ZIrlHNQIvhp9lkVBao/CWRqZzq+wNsS1X9SwYWdnqn+++u5GsJ6bO30g8YQ
         hbDty1Vcg1xLrHpmqXx4T/d+bWnwtb5IZ0nYcXBZjt+X0m2VTjF2U7lI1I6dP0/ZBNp6
         4yETuB578a71a35URNB5quRcsYX2L62sdV473r4UOs4Jd6gFwD/TEuWfCpLBwnzcTKw4
         mbFFCcIwLDI22ZpzwvS4iOTDcQlLtXqqR9R1csv7PGw68DR+SvwCVMYj9KB5rTsaITo3
         TXYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252860; x=1797857660;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n7sI5eKa13Ra+Aga6wtEFc/CWxCo3dD7Hyepwmv11a8=;
        b=JC81DyHaqGjgJwa0HA5VXicMRxqXdf4hOvhR2Xaob+wWHs33IE/VqYhgA1gjNA8L3y
         UlMEn5KPbmT+93OPcb7PyQpRjI6MW0PsY3JaRJtNcXs0X725hmDG4zJcciVN8lPxP8zW
         Q+B2jASndAebBdyYTUqiJl9frvB0rD5hVtcW07blzRizmcJTXqfY+sX077NjkvDR1fip
         +VThg/zffkWFLIOtyJEhxaylydGYZnumgvK6fHahPKLzqnOUT5EsY9z6GaEwRW5Tfl+v
         vmAD+8IN7myCQNItUPY6q9kLh2RqqMj6vK1NKvwm3VRT4MWWD+PPfDbODCNahgOpoQSy
         +E3g==
X-Forwarded-Encrypted: i=1; AL+hErFE9MV5H5FoTKaehb/zeqEaxLiXLmYxAfPUqeooqNg1x4b6wA/USMdvpmUEXk2aWitN4ZhcUc+csIpKntiR+mhHHQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHGN4JmEP4KI3ltJQPPBOokNQIDzALHvBaXTPu0LqnOq73wausS
	ORnIVxtcioTEeRqDG3ust6JIrFEW9MSNdYbgvDq/uMeAz5q4k7/cnbF874mnAJWB
X-Gm-Gg: AZFdTZdzHNLbm2UHQGXiQY+/xYw9H+yLudIC7kC22CCOim0JsXbuhfHQufJM3t2sRqz
	M4l30SktfQ+YDdc9wZMEkqu5ykRzNksHrY2TpBBjsHjXhweGKpk5jRrm8wY3o7Mq+/8gJoy+FtN
	WdCum1y1GDD310IAc7GBi+zA5WTTNFZlXKmnT5pn08Cc+nSgU/gcjIMyUwb4JRwvNY02Q38xvn5
	KTsaK1wC4veKAkmhEVsOYLm1QSbJvpFb/dFtaX7gn5VAu7A55nJGg1VuTa3I6bCO0P/GCXyVWgn
	2f+uMFYlpVFYSRVDACFEA7nZKwSC+4wKNxKwxP5KH2mkTAv0geWpt2XnaghAesfa0xkmYPlLqpX
	RY6HaEfQr2AnfrpuqmJkqUSs4+ft616qMm50aT1M1mNdTTQDy5Yw2Mai6mOQ8MgztkTdLm3UEiS
	mfkS5pHhEeOzhgNMTUlU2Ed4VV7QTaEfK2IictQisNMJwpEJW6HvA3jabVoGNoHSZ36uPGl7snn
	EX+z0KQeNrYs8IvjZLA2Lu07C3rGx/NLd25Yjlyrsvcb+tpspNjoHblkEpGSSFlAF9Uo1G4jiTj
	CW4qNBv/r36iiSns442AHezyw00=
X-Received: by 2002:a05:6a00:148c:b0:8e1:e0f2:4f80 with SMTP id d2e1a72fcca58-8e9ea2d50a9mr4463871b3a.43.1797252859751;
        Mon, 14 Dec 2026 04:54:19 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e5adsm3555794b3a.26.2026.12.14.04.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:54:19 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Subject: [PATCH 0/3] phy: samsung-ufs: Restore PHY state after failed
 power-on
Date: Mon, 14 Dec 2026 21:54:09 +0900
Message-Id: <20261214-samsung-ufs-phy-v1-0-2a61ef0a9cf8@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAPLmH2sC/yXMQQqDMBBA0avIrB1IoqTSq4iLGEedQqNkTKmId
 ze2y7f4/wChyCTwLA6I9GHhJWTosgA/uzAR8pANRhmrja5R3FtSmDCNguu8oxsa9Wgqr5y1kKs
 10sjf37Ht/pbUv8hv9wbO8wL+QqnOcwAAAA==
X-Change-ID: 20261214-samsung-ufs-phy-ad80783c0a66
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-phy@lists.infradead.org, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0

The Samsung UFS PHY can leave isolation deasserted after a clock
enable failure and leave clocks enabled after failed calibration.
The PHY core takes no power reference in either case. A subsequent
power-on can also skip calibration if the first attempt timed out.

Unwind the failed power-on and keep the initial calibration state
until all lanes are ready. Preserve the transition back to initial
calibration after a post-HS CDR failure. The last patch simplifies
the state transitions.

---
Chanho Park (3):
      phy: samsung-ufs: Unwind failed PHY power-on
      phy: samsung-ufs: Keep the initial calibration state on failure
      phy: samsung-ufs: Simplify calibration state transitions

 drivers/phy/samsung/phy-samsung-ufs.c | 46 ++++++++++++-----------------------
 1 file changed, 15 insertions(+), 31 deletions(-)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261214-samsung-ufs-phy-ad80783c0a66

Best regards,
--  
Chanho Park <parkch98@gmail.com>

