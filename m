Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047643;
	b=aE0+hMZmczXWyneT0j1m/JiAMer/C0WRTlKweT1pwEH2eqNXPtW6VpFjSBa/Mphs6RsS
	 bIxhzANkpyKOA+YX6QdncAnLowltaL+78bwIxAyYGQcBOkk6JFPHxYfUTKfzBQaOxjHqt
	 XMnsDlyfY5KxWwUjj3N8UWPWal5vXD7oij4SlLm2d/t518Tsw/POTnFZ1lSfsfBuIXQNH
	 SXPN23UXymtS1SROSoWHprbcRVouNa31shznpmZorcRVeZPfBUKRn2dga9NQ+/0LXCEzA
	 l8LWH8fR/g99Agt2s4HPLt3+YNhRK0Z7ttSngRZ3Gv+mghnLMilSo35uOSkuW21yfeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xMsKoJlgN2RqNfuX+jRzR45pwF2ZOvI+ob9jObbH4fc=;
	b=JF7QhPBf1/bkWl5GIM69CFk9vva+xlrS3OOBao8oF2EtbYbxWHHw7P1plrExq3iAu91I
	 mgNMLjwXhZ4EAZuqTgFFYjyJEVl6sZ5qHwk8m1YtBsuZbfT7kvFn6NtJWdri0VOlP/L27
	 4sZUE3A31i2f7ydh6w1IFF2fTUeMV2sJA86NS0NOIlfZR3ZiOQQfXRZ6+aNbS9TB/N8kM
	 KqimhFn74J2RBVgRLkKX2sqbblIxiDJuDT+7V8sjBJGLWLArT2yEyURBl2FnESRTX4fa0
	 ra8nTSr9Twol1kMdXkyCrIkoM6kp7yn22qKF87E8HAbMX8ojy3IZHHoD8AKJ4X800Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvGXPABJ;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39C7606A32C
	for <linux-samsung-soc@vger.kernel.org>; Sat, 12 Dec 2026 03:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A39C7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvGXPABJ
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0213202fdso9630405ad.3
        for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 19:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047642; x=1797652442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xMsKoJlgN2RqNfuX+jRzR45pwF2ZOvI+ob9jObbH4fc=;
        b=AvGXPABJrMMvKD0+LLijgR7N9bhsVd7c6tnF9MIOJ01XGoAytm2wcm11puAhC2v9G2
         dYHZtUPCKJonrZDuFLbj5Jg9x1k4cvNEfs6nN8T+LrKfVTJ8oCEbZ+y2ycDpSxftOCD/
         D1rXPkoBIAmewQJCNc4zdkYHr1k8DuiAxIVLgVSv9bLUuxOe5lmLWZPIdtQqyPDcxRZ5
         NHCB7aIg1pE6XMIRj60s3eNfTT4NaINQDFcdFpviYWxCII9K2SKIlKBHjbJ4Xi1IoQI0
         vU3RFwDTKDwyxNw4+PZXOwmuPNZ3OJ7nR4RnMFhcRCDWn3c2WFgg0omDrnf+VlcgTCCy
         1wpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047642; x=1797652442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xMsKoJlgN2RqNfuX+jRzR45pwF2ZOvI+ob9jObbH4fc=;
        b=EetXYMrxTJlqDIPE1X3azd54wQ9wuzSchtcSpni4Jx6or2ngS33a5MsXN2UX1jmAs8
         4euK9XgV2qI6Sq4bNfli1YHKYdl3roF6HPjIfws0myPZN5/hkENfZNw+mwM6LPXUuIFc
         ZVH3+qfIAwNiR2tvlKQ9i0nQwnBWs7YzVDTVRYwZLXqsQcyyxIWDSp6gxt5aZsaHw751
         qd+NVzgpYzyayyqBJ1jqgIu2OKTUIl8zcWJobgf7xGvHnGbIIIfJ8fBwOLarh0zbSDYL
         fiAp8tygTtWOkNi2CMlhoRli02jo3neg3LxOC6zxk5QAKhOVtxhtDN2dB3B4OKaQjBXZ
         xFPQ==
X-Forwarded-Encrypted: i=1; AL+hErF6fzSqC/6fUXxAiHGZfeBFijDGLAvRtGSitAftmTsWWj2MFiKs+ZUuZJK0XBfV+BYTAJhNLK1s51PU0tnVc32CfA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHDV5V86hi+yueZ4VKT1ELeqALVcugPL3P8QxgUvO95yBn55vs1
	RKPbWHl49pF2/xGhk3ZCW+z5ie+28TNwJWHXUi+zNGh73zHwAY4Vx5Sg
X-Gm-Gg: AZFdTZf5UgDVatPnBTF6Dbz51Zoy3v935BnVUz2R7pXegvukR7BwZ4aeA9CVCe9gR+a
	XFVwY9Te4pEpG9XPWaTlK4idjugKlLwDI4nKWgpXi+99EsWOd668l4jSJpa9gS8gvE2SLtVkKQu
	Ib0oNPrqU08YSz6/Mg3oVo1ynDElqCyvOjUoFe84Fbrg40itboEajvtxXXcjhMHgCysob8cHfX4
	PVj+Ofy1ERretmihRRNg3kvQZs/25RLZNtWw8v1HWRsp519NWB31Uu0tScINBsDQrLw1O45PyUh
	XG/jbQpS7x8C0PPijFfMsJtvF5bzOmJX7yVd+cVYFFkD2Mrmg9INHfHJkL4zvpguM4LgRXW/A8J
	9QRaOwqROrxlnm/mEHDRyPAAqOp0zVz9HwFMxmb587+3OTTQCOUmPd3h6Ag0pnLmxEY1X6I2RH7
	lkLwwXykKwt6kmotny3e8YYxoYxgBEBQzKc1nRE5of9W538MenxUhAjXP60XdKuECjiGmXXRMGH
	BY8SlnRz0eRkEbmNf2/Ir+FnY24VueIAs/ls99cZ3k1egWViz7NfFG39dxQNrdTv0D67WtWnsH4
	bwqASF3L8VFMIWNkyDzFeiqPcx8035VD0/xMbqRNxnVobjZzCK5dV3alOFMxLwpM
X-Received: by 2002:a17:902:e944:b0:2df:90d4:7847 with SMTP id d9443c01a7336-2f49f5ab013mr5356015ad.35.1797047642017;
        Fri, 11 Dec 2026 19:54:02 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:54:01 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Sungchun Kang <sungchun.kang@samsung.com>,
	Shaik Ameer Basha <shaik.ameer@samsung.com>,
	Hynwoong Kim <khw0178.kim@samsung.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] media: exynos-gsc: refuse buffers before a size is set
Date: Sat, 12 Dec 2026 12:53:23 +0900
Message-ID: <20261212035339.4046385-5-nirvanahyj@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212035339.4046385-1-nirvanahyj@gmail.com>
References: <20261212035339.4046385-1-nirvanahyj@gmail.com>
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

gsc_m2m_open() sets a default pixel format on both frames but no size,
so the plane payloads stay 0 until VIDIOC_S_FMT. A VIDIOC_REQBUFS
before that gets plane sizes of 0 from gsc_m2m_queue_setup(), which
trips the WARN_ON() for a zero plane size in vb2_core_reqbufs()
(v4l2-compliance does this).

Return -EINVAL from gsc_m2m_queue_setup() while a plane payload is 0,
as it already does when no format is set.

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: 5d71833804a1 ("[media] gscaler: Add m2m functionality for the G-Scaler driver")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
index 9ee5500c7f58..28beb38b180c 100644
--- a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
+++ b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
@@ -238,8 +238,12 @@ static int gsc_m2m_queue_setup(struct vb2_queue *vq,
 		return -EINVAL;
 
 	*num_planes = frame->fmt->num_planes;
-	for (i = 0; i < frame->fmt->num_planes; i++)
+	for (i = 0; i < frame->fmt->num_planes; i++) {
+		/* no S_FMT yet: open() sets a format but no size */
+		if (!frame->payload[i])
+			return -EINVAL;
 		sizes[i] = frame->payload[i];
+	}
 	return 0;
 }
 
-- 
2.47.3

