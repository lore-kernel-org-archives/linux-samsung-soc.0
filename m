Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871089;
	b=LKqPBbpmA+iO1iZOlVV54772DXw0W4vzjD5bxkAd/KuuK+WIQBIiiTV2kJTZyRDm5tJV
	 AOhA6JvR8FAn1e28GWY2fSHiuOPfmenNaY28fyUJp5qmGZZoq4b+f+KtEY3g0LC0i8dGw
	 yUnwE9uhGs7E1tVTuLjKpoRXCyHpSs3H8xbCeprSUr8UktYf/FB5BT3327C8NsNSoh7Th
	 TLB08WAWQkcdLUAPWb4x7WvAOI4SdebXIZPRzdernpQyd/kFpuMZEuV/lLz781bIpdl+W
	 hIY/RnGdoz7XMrzokgrojQn+IqHtUyZXYyWIENDcNk9EbH+mPL3/ocbDhFADGefxxiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sNueAeAADV4lSmBBY9LLhGdeT5zklD9EGOgRYZnxJ4o=;
	b=zQCfg8EYAJKBS3xojz8pOgIdgOR8T6Q7uOxlHoMCXVHsNff//hgDNU+jWo46DevFYSAr
	 puoKlW/5/mJsh5y6ACyH7J4YSQkt4whMbpefvVR0wDX8JasuR4RTa3sdYEL2Yf0HgunLm
	 d8xyS0r7l/MJkKow+FnDqchySwBQFapGZIZJs58BENb3ain5HajyfpsxqbX7OVviMruYR
	 NJG5msI5YlDZ6ABLPnDhydiA0jgHDI2l6VrCDfgbw/ljNDO3AS87ZNoxemFijpS1MpjWm
	 mOuKYGoKlmbUiPbhtXl6dxtvm/Lig1aNGyOKZ/rjH1y7lVBNS1czpiFqNpVvxKof99Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fM2aSPvQ;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5998C60A5BFC
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 16:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5998C60A5BFC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fM2aSPvQ
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so1722730b3a.2
        for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 08:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871089; x=1798475889; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sNueAeAADV4lSmBBY9LLhGdeT5zklD9EGOgRYZnxJ4o=;
        b=fM2aSPvQkDnlSBexcNcMpyPnoSGNHRgCrn/Xzrfwaga1Sb04Z7EHYF1rKmTnqCSqY7
         5Jk4v4Y5XOqS7PCr8PUAt08t6trQmEkgfbKJyZZVGC4sCsGkCi3skKqSjl0xvmpKRden
         lHUL65v9KgSaNHw4injbOxbvXqwClPBVhTGymYpbW74bD4WyZueQ43TvtRuoIo6o7GtP
         aj5v5gMnH7J4Ss9yKudVEBDGOtH08T5FkV8iPa8d60Bk39PLsI/UOMGjG8FI1uvFjTtg
         hiFNfiDSupe24GXRdUBk1rd4Mst9k7/XuFyy5dwmSOs+KeGI6e/t5EpV8vjB0jWskpg/
         10ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871089; x=1798475889;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNueAeAADV4lSmBBY9LLhGdeT5zklD9EGOgRYZnxJ4o=;
        b=bWT7yP6BuaRPw1h9QY3vVD5jOxf1rrPxVPbdp0BHf0VtQC1B9uUXIfHHfFlLgMRjjj
         2z07hXuS/3T08T/UalNmQcxwRjlIQNGk8145dDQ8yIo7beTqvhLMDU8XBKBVKmhY91Zl
         B2kYWZwxq7zW4NVMuTxK5EEOgqluToOvSVpoPQWX5nUdyhyAwQmsIfKA+D+AUYNpfOI9
         CJqjvl9MB4uCBI/XLWqONg4ZgH8wMSUzesQAL9sHJ1CeoBjFHmARS/dVhb0zniI0daot
         owT0plvo1bhmCMdmh3S6RTA3eJJmfBgD1xhf+zGeCYKh8TxGXWidakkxisY1DizRW+kt
         1QpA==
X-Forwarded-Encrypted: i=1; AL+hErHkH2CsKrG747G048UmKtrae+3lBVvS+5cGh/+ImS/RRBEwjom3TS4aPTpJ8P29giXblwonDxX+FWOhtfZaqLZbSg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFmAN1/crTmdKd6drKOepcupthanzdi5wrlYng8tUvYGhc7V5z+
	ViKddEvevJJYR9sF+sQqeauwT0QzJHZ4QDYFRqdJTCZ8SSpNPhq2feEC
X-Gm-Gg: AZFdTZfW8zkw0Hvrj0mjHs3y4+wSbTG8A/PRk+K/cWbOFeXoA0YxzDDbBmeKf/3hnIA
	bPZ5L09MdiAZ+ObijcGgx5eWnLzXcb3qiRo4xjW9TjB39BMI8QCn1lVQE0kh/7kEoFMXhi0Yd4W
	HPkv/BHapR9NZekI37AH9n11B3oWrpxmr2sq4hLZWyBPSpB4slJ6HxBLxdL83eCyIJZOPVlP3f+
	ToAwpHRHoBIf8y0K8WPk/i94g9cv7i61vMHxumntrH2QS98liuevI6lU5gUAqfJAns4kEeuzRdB
	P7oXoPIR2pbTV13B2kBtqWHXRx2UtMlhXRhe9t/3Wznz1lBVYp2+5vUai7j75nSI+euTsEQpbdL
	wiyKHTe38CaWi/4jP32XDIh9rArNPlLFPFQaB2txfSbKDANVDnrPjiHgMhz0qJTS4BKWKEIjBOA
	ry74Il20bzSbTO2jHhaGobrDoq1mkN1Vlw5SoC2QxltHS9X+QaY0itB5KqJO7iZvvNaffPI/K6O
	4h+YJZ2giorMemr36rjnF+CbDDKcpYW9P4cOQL+sbqwR41AOPN8VGRQS+n4Gos6g/YVS5dcWO0y
	voBwzdOeB7fon+9yOB2udjZqpzb/5a6Q6HwL3qdXp/AkbRPBvzktim+u3BFYOx05p4rjUqaJSCZ
	0PMuE8a8LJsHqPcoer41ETVQkP6ztCf3sbIVP25hQqHE8EB4A3WG9LC7CeaEjsBivKWjsE+L6Aj
	wnwra5q/SR+xM=
X-Received: by 2002:a17:90b:4a41:b0:3bb:9565:8ba7 with SMTP id 98e67ed59e1d1-3bb95658ca2mr2013749a91.30.1797871088491;
        Mon, 21 Dec 2026 08:38:08 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2019-f1ff-b52f-fe05-2019-2640.dynamic-ip6.hinet.net. [2001:b011:2019:f1ff:b52f:fe05:2019:2640])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm8249663a91.8.2026.12.21.08.38.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:38:08 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Maxime Ripard <mripard@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	Kaustabh Chakraborty <kauschluss@disroot.org>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH 0/2] drm/exynos: Fix runtime PM usage counter underflows
Date: Tue, 22 Dec 2026 00:37:58 +0800
Message-Id: <20261221163800.14863-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Two places where the FIMD and DECON drivers drop a runtime PM reference
they do not hold.

Found with a Coccinelle script that checks runtime PM get/put balance on
error paths.

Yiwei Lin (2):
  drm/exynos: fimd: Fix runtime PM usage counter underflow
  drm/exynos: decon: Fix double disable on unbind

 drivers/gpu/drm/exynos/exynos5433_drm_decon.c | 2 --
 drivers/gpu/drm/exynos/exynos7_drm_decon.c    | 2 --
 drivers/gpu/drm/exynos/exynos_drm_fimd.c      | 4 ++--
 3 files changed, 2 insertions(+), 6 deletions(-)

-- 
2.34.1

