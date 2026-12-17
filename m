Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524695;
	b=zl5q7tYTUghMwiKyJKciBiR4r9QyDtb1T2I856ZZemWAi7YyZW3mKhosEwVEdFClU+2B
	 qqAACH9vYupac7UnBZDIsigz8/7XSrRhj1BsjhlDPqx12clNu/rgCBTNrC35OzyLwARLf
	 gL6a+kNwNuG8VC1+1VgbywOnJ2gQ7tGF4TOzgynYKgG5Oqwb2i2HEbbZIQtsZg6wu/Wna
	 JkLCoEh5NlkVe/7dR8ZleIcZH1ujtUouceACaTBN3VLCviMUFr+3UjQO5Q83cyttSj+PX
	 UdPWHLDKEo74Uhh9VSs214W27M6yqKoGJa8hAIoygx7jHVTVBgkROTWnIOKK8VRX/JQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=hbK8G5S2jrCFdp19sS9YCsh6j2yBVfd7GQgWIms2dVo=;
	b=gzUEcoisr/KQyx0QltFFGTNeJhYAEVCCCZzbufjzVlpDoth5wGBdnFzMyeAL2G7bqld6
	 ScVYzKY6dCgXkezlwFpx83B4FBFRCuBBMIBlQRnoTRgz+jWc6bTLHQV9nTvqKaLSl9dWL
	 RoW6vcCpvkidUaDLoKK0hHMX4q2V5yKThEn55t5ZDZsv07UAx+H+/+vXCRJJii002QWXY
	 SUyf3KQjpDnNOEm9TSksx5VX57+lwOWfrNT1XNWRT1Q3MClMxH5lJha0PyCOI1PiHWe4P
	 gu0bO1+lZS/hYjPlUHPLBiNTYoQ5aMsGV84sKaRxdIUrut3ngJDk4+f+8BXqNwgKmnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nKzGgvf/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.69
Received: from mail-ed2-f5.google.com (mail-ed2-f5.google.com [74.125.228.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25118606A688
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 16:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25118606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKzGgvf/
Received: by mail-ed2-f5.google.com with SMTP id 4fb4d7f45d1cf-6c41c2b12fbso357129a12.1
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 08:24:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524692; cv=none;
        d=google.com; s=arc-20260327;
        b=W51IPSngR1iJN5aA1rzMlut6kSPij34ssV4OuvV18SyziM2zlHsnL/sIfb3fEMZ8Mm
         cCzeGwxDu77nCBEhO6v+JlrnYg2xq171wk0GBYvErB7kksKTw9K2fTIcI+baIA+DBvBA
         iOCuzAwAtwBDTIGRLZ7Q2PzQsS+JHo6EKIc/KPirTFB6aZt7tQY3POmU9xxmlUvTD2Ri
         H3zSTB7qK+ZTuIjoclCu7+eGOrXY2pHExYs5d7QdZZDavODgNP0SwJCU0AKGt4WOZYJ/
         q17LCbBXK0fsWITnRJAgWjNOdseCg7UqHlgcs/RLEOA3hrmmwwbDjKOwYuQxy2wKTwCq
         BbTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=hbK8G5S2jrCFdp19sS9YCsh6j2yBVfd7GQgWIms2dVo=;
        fh=G/ZAZko+5aHkmPZ7sg6Diedk//IsWcbboISMCRqn9YA=;
        b=LEUGKcOLa7IhU0FRhpty50kXXJWSq7WFS9AytjiakbsXKUXIhhb33a9A090RSbEUGY
         apJhg66PlQPPcI696xhteRIetwug1zcMygBXGI1oYFqRQ02L6Lm2A/cdI7287eqCDVpE
         TyGt2G0gfJNCin1Mqxne/VyvRwPsS3Lm91yNiYZeFIEXam2OZInM6GW6TeBiTA5Ibr2L
         mFCMfyH0l133dsd8Mzd2NXQaGe78jG6qEu11iHaRPwQaiHpJ4tKgeXSRZGZwZ3IOaLeL
         I4fALm5EWLzlJkZ0wklBxsChijpwe3mVYI9FCJZn7ns/w2UBISlrXhHE9uoTtIsDAuO+
         Dalw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524692; x=1798129492; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hbK8G5S2jrCFdp19sS9YCsh6j2yBVfd7GQgWIms2dVo=;
        b=nKzGgvf/xoNb/IZc+Vw3e4Drced0RatOape7RPyNpXKECigZv2ZctF733R3/ScQo14
         lAGzt0RnJQ5l70sDlO8gvTMZ7HQkRk8nws094C/Ulh5BimEJ5un8aJeGkiwWq+GsOwMZ
         nc3kSTzH3r1T0lfAeJt/oHmOtLSa/OdsrJRxjMLdX0U5zH3HteU8RveVunkJEei5o+FM
         qIWgtW5JV/O+8avjf6HaORrasmuw/JIspFowK+QTodQ/Z50GErJobG6QiSMyJAXKWgbh
         RRhkYnIv+Vqc2BeY4AVrFL2ux2bD1YYeRl6p47BKUhM+a0xwkVel50gt9NrVPDzYuSh/
         dU4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524692; x=1798129492;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hbK8G5S2jrCFdp19sS9YCsh6j2yBVfd7GQgWIms2dVo=;
        b=TEBMluLU+haKsYBMkbuX7y/Gte2iZv/b4k1fgLHT2jKMpwMouq+eVUaxU5Z6fsqUpC
         Z53OnXsTQpvc+F5aD9VMnaQ48F6aJM+nTOYieGnSCDpIuOO3GrxI8K9VH29FFrhnRqRW
         7fFpOzKFmj781Wcael8y5ZuhDspve0JJap5Sh7Ce1MIgE1lvK1uuq3j+/KXL/MEyQBin
         3Vz+4l64tZmX1UC+LdZeZnpUoO35sRoNPfOg0qFVh7fV3tC/dCmqoWl6CBZ8qwGYudYJ
         +B/Lmk4zHk7rnHQ5lcaESEs7i63OEpzY/oemKHbWwIwiwNCTFvaHt3olCGKHUFhygMOn
         ABkg==
X-Forwarded-Encrypted: i=1; AL+hErGx7dbqJij799aljfTFYolfEoMViM3U4VosgfvrgXhbbhqogjW1ALrTg0rtc2bh4juym5iMZLOGsBZNEfE4ORVq6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHS1wM+Fnz8LGcMhcgfcAhRnZeo6d/MZOhBKLg07Oz5b98o/MON
	BE9n9fxD65tMS1VMhuQPXQIkKVYcQ7EUivD/S/h6+TI3C4i0ela1K8suI5HhQLI8lwSP1dzsysd
	mBD8uxcxxHOfOywzRCaaEhln3Kk67Npc=
X-Gm-Gg: AZFdTZcedM1CCPbRW87wkF7SBX7QP/+6XNacgcJPE9AaiZg/6sytQDMz6HlzTXHCIY+
	jXgvLORbq2tHxRj4bjiDbSX68YVFTsmDCPFDeN/P1D3O9L1QNhPKfPUdzrksfnzHe5f9pwMSqzF
	+mBZuhGNUCcP5P6KuF9BzoqtKuTDPeZstWz19D3yZNy9XYt0FI/7Qi9YZJmRfQ72ga3AH2Z7mbv
	Ad2+NWn/8CMr9feHhi/Ynv8Ua+QdEkMv5OH3e8e85C+4Qjagc0McM8Hj+RhlingRxPHI32qpNPv
	p5dOfj5aOitdkuOxAswCO61nEKZgXre5OgjOxpDuxWalIuH3XiAowMcKyDZ44S4bRgXMX2D8INY
	T8FHGqUAkzOT3unBlDlmVIrvPaPi0UY+zzFy225oo+3jn1Cdbl0WMd9yrqQ==
X-Received: by 2002:a05:6402:c542:b0:6ba:128d:24c with SMTP id
 4fb4d7f45d1cf-6cb35d3e226mr1014466a12.34.1797524692288; Thu, 17 Dec 2026
 08:24:52 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 11:24:51 -0500
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Thu, 17 Dec 2026 11:24:51 -0500
X-Gm-Features: Aa3M54rqW7IsDX4KwBxSSe1zCfq8k3RW64VoGzus-PNop6cxBzlBHA0sMnthz_8
Message-ID: <CANiBRxcAUNe-2Xz+daGksOb++ytEzLjM17_5e+ooRYNmd-TGCA@mail.gmail.com>
Subject: [PATCH] iommu/exynos: clean up runtime PM and dma_dev on probe error
To: m.szyprowski@samsung.com, joro@8bytes.org, will@kernel.org
Cc: robin.murphy@arm.com, krzk@kernel.org, peter.griffin@linaro.org, 
	alim.akhtar@samsung.com, iommu@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In exynos_sysmmu_probe(), if iommu_device_register() fails after
pm_runtime_enable() and assigning the global dma_dev pointer, the error
path jumps directly to err_dma_set_mask and only removes sysfs entries.

This leaves runtime PM enabled on a failed probe and leaves dma_dev
pointing to an unprobed device. Disable runtime PM and clear dma_dev when
it references the failing device.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/iommu/exynos-iommu.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
index 7c337ba..86908fb 100644
--- a/drivers/iommu/exynos-iommu.c
+++ b/drivers/iommu/exynos-iommu.c
@@ -829,7 +829,7 @@ static int exynos_sysmmu_probe(struct platform_device *pdev)
 		ret = dma_set_mask(dev, DMA_BIT_MASK(36));
 		if (ret) {
 			dev_err(dev, "Unable to set DMA mask: %d\n", ret);
-			goto err_dma_set_mask;
+			goto err_sysfs_remove;
 		}
 	}

@@ -844,11 +844,15 @@ static int exynos_sysmmu_probe(struct
platform_device *pdev)

 	ret = iommu_device_register(&data->iommu, &exynos_iommu_ops, dev);
 	if (ret)
-		goto err_dma_set_mask;
+		goto err_runtime_disable;

 	return 0;

-err_dma_set_mask:
+err_runtime_disable:
+	pm_runtime_disable(dev);
+	if (dma_dev == dev)
+		dma_dev = NULL;
+err_sysfs_remove:
 	iommu_device_sysfs_remove(&data->iommu);
 	return ret;
 }
-- 
2.56.1
