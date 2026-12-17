Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516499;
	b=LsQPglD/T3xBkkINDJuT1WJcvHY8YYyT9my1YwIl2bSQTXLQPB9mdsc37pXEehsnbOPL
	 0tc7JlDIKUO1VbjquBaQg6FrKEKnM64LaZ9DxpPAJURuox475bDpdo4kYAitMvuZZvGic
	 S/YYf6H+4yVPK2+VCyaJIZySnCi4rL+FpZqDaL3W6rGXzp4oxLQ1lGDSKdLpKpE7dNQJT
	 l+rtqIJg4Rjdg5/oO0d0TbZkNV5rvimlmN+IO1RuIFlrLdHJr4zn+MHI8SqCyDLA/FDiK
	 WdW9NH674FnHbVLtQ6Oo2haCDjg/tVc68OjUXY+nUYic11IPG4rDeCXcyVyoEEeCBiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516499;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=0X72EfbvBzhQ1Z5kP2b/S0bpAbm0fghDcnC8/OfLGoA=;
	b=TmRg8TvqedGq733ql7uGomgdDih6YvDCVjzG1XF4Fmk195L5NF1Awkj9hGjL7q0GgWwW
	 y0D7fiSb3KHDCKfcTV4N/w7tKh1f9Wt+At4fWEHUOUSjnjK3xWgzyeYR97NoOol2TI6vB
	 8S2fI7tKn02YKqf2VEtnSblAnI/G4IIsbGihw30wMBPteCn/YDxndOMFWnA0BipJVK7tf
	 49MRDvdBECSatms9gvYwoT8Dr6x00zYnMuX/E29kEh+eYeuYevujRMb2LUJ24rql/v9gb
	 jzKHyCP1GjiFCk9MVlFkl791oBD0Pp+6jfTRVM2NTB/lfgwS4oFfxekITHt5GK4BJrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=JD7Mctci;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B48606A31D
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 14:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B48606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=JD7Mctci
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261217140816euoutp022963235eaa3f1f75bc14657bed3173e7~yD7rJklC12841328413euoutp02m
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 14:08:16 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261217140816euoutp022963235eaa3f1f75bc14657bed3173e7~yD7rJklC12841328413euoutp02m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797516496;
	bh=0X72EfbvBzhQ1Z5kP2b/S0bpAbm0fghDcnC8/OfLGoA=;
	h=From:To:Cc:Subject:Date:References:From;
	b=JD7MctciTgdP2JVunlA3jo/BZKCrfXSm9v3HgoehIv4xMk8Z2Nggb9NcUp5WgyBrh
	 5gAXVLvicPdtlMJOBgQxlbiEHSexCqqwnaX6YFIh5jS2HtsDECTDwYRxQChsfwCvlE
	 b3vl9nu5nHIR5qD5Iouo4iudIn8G5XNuqRmmVabI=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261217140815eucas1p27a72b1bf03ede0347600b4f5fa35bc7a~yD7q1y3cY3107831078eucas1p2y;
	Thu, 17 Dec 2026 14:08:15 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217140815eusmtip150153c9b554fb013bfa7315fc3e63d57~yD7qZ7iHO0800608006eusmtip1O;
	Thu, 17 Dec 2026 14:08:15 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: iommu@lists.linux.dev, linux-samsung-soc@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, "Joerg Roedel (AMD)"
	<joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy
	<robin.murphy@arm.com>, Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin
	<peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>
Subject: [PATCH] iommu/exynos: Limit domain aperture to the 32-bit IOVA
 space
Date: Thu, 17 Dec 2026 15:08:08 +0100
Message-ID: <20261217140809.2272447-1-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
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
X-CMS-MailID: 20261217140815eucas1p27a72b1bf03ede0347600b4f5fa35bc7a
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261217140815eucas1p27a72b1bf03ede0347600b4f5fa35bc7a
X-EPHeader: CA
X-CMS-RootMailID: 20261217140815eucas1p27a72b1bf03ede0347600b4f5fa35bc7a
References: <CGME20261217140815eucas1p27a72b1bf03ede0347600b4f5fa35bc7a@eucas1p2.samsung.com>

exynos_iommu_domain_alloc_paging() sets geometry.aperture_end to ~0UL,
which on 64-bit systems allows IOVAs at or above 4 GiB to reach a driver
whose page tables only address 32 bits (sysmmu_iova_t is u32). Because
aperture_end is ULONG_MAX, iopt_table_add_domain() also skips reserving
the addresses above 4 GiB for iommufd domains.

Such an IOVA is truncated to sysmmu_iova_t in exynos_iommu_map(),
exynos_iommu_unmap() and exynos_iommu_iova_to_phys_length(), so it
silently wraps modulo 4 GiB and aliases entries in the lower 32 bits of
the same domain. This can unmap unrelated entries, corrupt translations
or fail with -EADDRINUSE and kernel warnings.

Limit aperture_end to the maximum value representable by sysmmu_iova_t.

Fixes: 3177bb76a8c5 ("iommu/exynos: Implement DOMAIN_ATTR_GEOMETRY attribute")
Closes: https://sashiko.dev/#/bug/linux-84920b6a-a6ab-42b3-b89b-e31bf39418f8
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 drivers/iommu/exynos-iommu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
index 18a5360081ad..5c2b38082ec9 100644
--- a/drivers/iommu/exynos-iommu.c
+++ b/drivers/iommu/exynos-iommu.c
@@ -962,7 +962,7 @@ static struct iommu_domain *exynos_iommu_domain_alloc_paging(struct device *dev)
 	domain->domain.pgsize_bitmap = SECT_SIZE | LPAGE_SIZE | SPAGE_SIZE;
 
 	domain->domain.geometry.aperture_start = 0;
-	domain->domain.geometry.aperture_end   = ~0UL;
+	domain->domain.geometry.aperture_end   = (sysmmu_iova_t)~0;
 	domain->domain.geometry.force_aperture = true;
 
 	return &domain->domain;
-- 
2.43.0

