Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047625;
	b=S+fSBa7oS9FOQEPXR+1RvohAdPtXOknaPYZam+ZwjjIgyHWgNjJ7lPx8cNMH4TjVj0K5
	 6F8QDg8McnP3B6PlFk7gK9LHAPu2Ymn1WhTXeu77GdLzM+EEGotYDtO0cJ5Lxb0aH9IZv
	 nlsqmFw6ot37TiDpmjQYxOZCv5h8GmvAKUf2oUD4KL7WW4L9sm1WK/EBY/PRdMbwwgAPz
	 moweoUjW01+NiSDYC+9di43NPKI93285rxzWRq97WnwxmNGaUNeUNIRq8iGbufwbeV+ex
	 wxt5r9p0Sn3HYd/qB5+Ac+feeXJJVPdhQro0kvpHPX/O6h9gGUU8Nkb2qBBiqxsl3YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BjsiJOl9XKznaOUBFzBYuZSQK7BFpIDJjJCWHQEFtAQ=;
	b=3Q1wWi6Lcohl+EBk/lT1kiiq1ii5MprUhGidTVTOtYOuA0HcuXD0rU72Im2+VaLIm83s
	 99b7bLxSfrwSjFFaFRpQdfxRtCbIKErm5ATwCsw0EsDSpdbMWRg7rVI3IeM2GtxO13ZlH
	 r6OCgIyamjs/k16Rrt3ep25r5mGuj/f0SKy2bCKlzXQwT9/zmL5E5XC0FWcJWLEPgdJN0
	 4boAE5ozcYbWYKYhGup8O76DD5EsWtCH8GyZSYqdP8buwDV1R2zfrBbKDQfH68oW7cjyS
	 4MAh0ETe9GMAFTqs8gdZJF4OQBAsIp5tNt+Z29a2LWJVR732WAe7Ttl9mL162+6QQqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tuf06n/Z";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD652606A31A
	for <linux-samsung-soc@vger.kernel.org>; Sat, 12 Dec 2026 03:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD652606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tuf06n/Z
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f11330e550so9029255ad.0
        for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 19:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047624; x=1797652424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BjsiJOl9XKznaOUBFzBYuZSQK7BFpIDJjJCWHQEFtAQ=;
        b=tuf06n/ZMYHt0HDSD1D4r7Q2K+yra/Y0Rq4u3Ee7x4yApCNo0lMJOCkslv5holhzVI
         XwJVluPTjL5EDdqCL83lnnAtxGPM09DcW0xYaYZSBfwN65PUO4onDOozxMAT5WE3nUTM
         ekKVHV/FRWGu9fnTuAjEHvOY6T37cjjELLS95eaCkED+kOYaSoY5GyOvsetm+2CTTDZc
         MBqxKWnJUfmPQMEoHHKGFRwYrCiyoLyFktB+Ehq/wHCjAKsjs4KzCbAqGbr1xA9EoDox
         WTV3DlxMt3KHB2B6OctRPffBguC2hHxL/UgvhkXKc9jBqzAywIDHE5+X/rGnZw7/qhaD
         0gSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047624; x=1797652424;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BjsiJOl9XKznaOUBFzBYuZSQK7BFpIDJjJCWHQEFtAQ=;
        b=BhoPtfLcuwBXmLm21GjsScy11sOazBz40FDNNnV7XKi4+vcQ0zZCrHmmmCMCqx9A7P
         RS2EDPpw3DqFfZwk+tcw/d780Kp6rSJaUBcM25/hRHffgaIbW1WRKNKXsilVKBEju99k
         ID1OoYWol25gGPrn8izB17GZlq+iT61w/9+oMaWpnRVvmXkVSiVqg7YiiM94SbQxaySf
         nEiD5fZNq9R00XiqHqIK5XBh94gLJDzUdrfM7P0KU5MN/cp5mRACkrH2DP++MbU0ag+l
         pYIdFiMPL07sDNHURYqHqFs8ZqMjYl+WSI7521aLUt3BG9zd4WKfx8PmI6vhj0zIsoAr
         8mew==
X-Forwarded-Encrypted: i=1; AL+hErGorU99tCVqgZmYb4EY2rM+iViUgmzrKhf3cmTb7P1XdxYDuUseBXl9JHJapzii2LcxuKbQlI+JVusFTyUE4xhBhw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG2TSWe+5zl2oWaAYf71ulyE07zW5xQ/6QxfzrZpzkxVfnB8cwd
	Cr2bQ4QIDuin2AXU8k1Uy1lTrAKuZCA7g9Z/6yw0nFFQPDw/VBhxEOWT
X-Gm-Gg: AZFdTZcD0zZdSZYiHJ0gzWKJUN+TIB918RdEN1ePmt9wisYNuZFL/avBgbsHiSPWS5s
	gNjV2zoam1K87Ar+681fc0uxbNKDLbLBgURssM8MN6xhkEZOCN+wtShzOjkTcHU5D+GoAAs7VxC
	i3WAOCru56sbz1r3zmHqqmqakhVhiPHzLI6QGi0DIvO3XmvyylWW4fPwaNUgL8JOPWEskPi0IAL
	EMyvuT16KCgZRHDPx7vnJX/5qsjwVBi/De1vm78UT1KnXjQJFQGdFnNQ3j9JFhZ7XXX2eTq43mA
	L/DW9P7Lxywu+B8wq6UooFg6fg0qhOwaSToS7QfeTatgmwqmkW4+MRvHUJv6h3FAlh5n8GwMF5j
	9H8nkCNEmmtOSdKGhNom/UgDNVvz2T7Jc9iCEz1zzuZwtWG7eTwLZxySdcfinWibHfHqndT/Pqn
	UkzgbbpkooPGKGqzckv6xsbYWEcWRRSg/o+CXdVBxq2YkMpmZYxgT26HnU2ZrOKtxJ/llCpaBI1
	tXqiNgFGZglLtAOSRqbAIzsOpTADjMIThs32UpUSEhLoLcI0lM7l+TPbwx283MvD/oJltH3ow6s
	l+wfcQ/+QnIHQw4Tt2Dn1nRJ+LOYAp/1/q673SrzGJiKkG4v1AJGvDocAfW46WBo
X-Received: by 2002:a17:903:1aab:b0:2ed:3eeb:b0db with SMTP id d9443c01a7336-2f49f5798a3mr4774935ad.17.1797047624153;
        Fri, 11 Dec 2026 19:53:44 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:53:43 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Hynwoong Kim <khw0178.kim@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Shaik Ameer Basha <shaik.ameer@samsung.com>,
	Sungchun Kang <sungchun.kang@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>
Subject: [PATCH 0/4] media: exynos-gsc: fix selection handling and validation bugs
Date: Sat, 12 Dec 2026 12:53:19 +0900
Message-ID: <20261212035339.4046385-1-nirvanahyj@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Young-Jun Hong <nirvanah@nirvanahyj.com>

This series fixes three selection-related bugs and one buffer setup bug
in the Exynos GSC driver.

The most serious issue applies validated selection state to a different
frame than the one that was checked. As described in a separate Exynos
IOMMU RFC patch, this can allow the scaler to access memory past the
end of the destination buffer and trigger a SysMMU PAGE fault on
Exynos5422 systems.

The patches fix:

  - selection state being applied to a different frame than the one
    validated

  - G_SELECTION always returning -EINVAL for single-planar queues

  - S_SELECTION validating scaler ratios against the wrong frame,
    causing source crop limits to be checked against destination
    dimensions

  - S_SELECTION accepting and storing read-only targets

  - a vb2 WARN caused by REQBUFS before image dimensions are configured

Testing was performed on Exynos5422 using a 6.12.55-based kernel.
The 7.4-rc1 series has been build-tested.

  - a selection test program (5 cases): all passed
  - CAPTURE crop/compose compliance tests: passed
  - vb2 WARN from REQBUFS-before-S_FMT: no longer reproduced
  - IOMMU faults: 0
  - GStreamer conversion tests: unchanged (5/9 passed)

v4l2-compliance 1.22.1 results:

  - failures without streaming: 9/46
  - failures with streaming (-s): 10/55

Compared with the driver before this series (with only an earlier
local fix for the frame selection), this series:

  - fixes S_SELECTION failures (formats.cpp:1489)
  - exposes OUTPUT crop/compose failures because G_SELECTION now works
    correctly; these failures are caused by the separate issue that the
    default OUTPUT format has zero width and height after open()
  - changes REQBUFS-before-S_FMT from a WARN to -EINVAL; the related
    reqbufs and expbuf compliance failures remain

The following known failures are unchanged by this series:

  - control event subscription
  - format description string mismatch ("Y/UV 4:2:2" vs
    "Y/CbCr 4:2:2")
  - default format width/height of zero after open()
  - ENUM_FMT handling for buftype 9
  - TRY_FMT(G_FMT) != G_FMT

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Young-Jun Hong (4):
  media: exynos-gsc: update the frame the selection was validated for
  media: exynos-gsc: use the single-planar selection types
  media: exynos-gsc: reject the read-only selection targets
  media: exynos-gsc: refuse buffers before a size is set

 .../platform/samsung/exynos-gsc/gsc-m2m.c     | 24 +++++++++----------
 1 file changed, 11 insertions(+), 13 deletions(-)

-- 
2.47.3

