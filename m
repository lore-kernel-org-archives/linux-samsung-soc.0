Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237813;
	b=LjV1e6Ks7Do3U8wMmlj2+LndEKPOWlxqWX++g05DyFCKM6w8N75v+UHwvaKY/b4hrfBA
	 53miE33unvPSGVvSYp9sKqSqZf0C6VUINf5a2zXdl8bhFFXGBb5TuygduUVNNCaIw/Ow8
	 ld5dobabx5mzgw4nb6Dd0DDTjrXL9sYpUqLFH2shao2tqsuGXjvogCSyRzeof4xmeTp+f
	 k7hkCcINQN+qCIlZ6p4a45WaIJz1WojPZ16j+LShoWL+H2uc/ndMPpsIEeFU2Btjwwhfc
	 AUaAoz/33VT3nf/QNVBcrbHlc9YLNwYHDEBrRiJSzOUghnjOcxY+spLdLyPjK1EJd0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237813;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=eWtcGJBPwYrkazrhI6vbX8hLe0B/EwKrC6LzZe5b9Gk=;
	b=h7jRt+HLhZ6L7bLWl4wTCJNWx++ktB9ug8m98/Z17eV3h20nZeLMmQmURILeXpV4js1/
	 WaskWx/xYAXvS56S03apKFypI1XL9hGeAWc9zICXyIMIdctpdfDecxHCXrdy7j3mOf4bh
	 mpptqIRsogh62HQ7E/cpotoNdAwnCGmJuhb6zJWUDNQkpK66w7/RtL5RzzSHtDpcdLS3B
	 CPucGUptQ0yisc6+9ACgQadfxKmYEi7A4uijn5e173eTz5x7qwK7lB1c52RnY1gw2DOFu
	 V/A1iUvwMi+7qa9wLpxwBB4MKazVB76EMuESt1aOOFiS2WgQRwCpXQBiHdCYflNMbwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=b7yQC0Gn;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93335606A329
	for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 08:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93335606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=b7yQC0Gn
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261214084324euoutp0213c14c02ca642be4c3b2c7612e2fac99~xEkLtOnp_0932909329euoutp02D
	for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 08:43:24 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261214084324euoutp0213c14c02ca642be4c3b2c7612e2fac99~xEkLtOnp_0932909329euoutp02D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797237804;
	bh=eWtcGJBPwYrkazrhI6vbX8hLe0B/EwKrC6LzZe5b9Gk=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=b7yQC0GnLu0h14+EBwRDbmnkIrJ19fszFGHFSOtNIU9gXOM2HDvPGoipSveEbZNiL
	 vyBDVZM1bMvdl+9oKiI0kXlhhWfrz2lX45B61HjZaXLqeG6AZVhPmgGqkChzRinmKd
	 63jg0LhBoS0cgg5slDKFmNuTWLoeAgFLuxXdQrjk=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261214084324eucas1p1bc5b3b2bce3ab445b08ee7215bcc8ab0~xEkLVxF-02424324243eucas1p1L;
	Mon, 14 Dec 2026 08:43:24 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261214084323eusmtip2214ffa76caaf92e17e9fa74d69df797b~xEkKTHR_C2944929449eusmtip2L;
	Mon, 14 Dec 2026 08:43:23 +0000 (GMT)
Message-ID: <761d8c4f-0d15-4a32-94a9-cb498d8b0737@samsung.com>
Date: Mon, 14 Dec 2026 09:43:23 +0100
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH] iommu/exynos: Unmap freed LV2 tables in
 lv1set_section()
To: Young-Jun Hong <nirvanahyj@gmail.com>
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>, "Joerg Roedel (AMD)"
	<joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy
	<robin.murphy@arm.com>, Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin
	<peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, Joerg
	Roedel <jroedel@suse.de>, iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261212035442.4048322-1-nirvanahyj@gmail.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261214084324eucas1p1bc5b3b2bce3ab445b08ee7215bcc8ab0
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261212035453eucas1p17364a56ccc0bf169c4fd00cd5cc7ac80
X-EPHeader: CA
X-CMS-RootMailID: 20261212035453eucas1p17364a56ccc0bf169c4fd00cd5cc7ac80
References: <CGME20261212035453eucas1p17364a56ccc0bf169c4fd00cd5cc7ac80@eucas1p1.samsung.com>
	<20261212035442.4048322-1-nirvanahyj@gmail.com>

On 12.12.2026 04:54, Young-Jun Hong wrote:
> From: Young-Jun Hong <nirvanah@nirvanahyj.com>
>
> alloc_lv2entry() maps newly allocated LV2 tables with
> dma_map_single(), and exynos_iommu_domain_free() unmaps them before
> freeing the memory.
>
> However, lv1set_section() can free an empty LV2 table when replacing it
> with a 1 MiB section mapping, but does so without first calling
> dma_unmap_single(). This leaves a stale DMA mapping behind.
>
> The freed memory can later be reused for another LV2 table and mapped
> again, resulting in duplicate DMA mapping state for the same address.
> With CONFIG_DMA_API_DEBUG enabled, this shows up as warnings such as:
>
>   device driver tries to sync DMA memory it has not allocated
>
> On Exynos5422 this warning was repeatedly observed during GSC buffer
> allocation tests. Tracing showed that the same LV2 table memory was
> mapped, freed without unmapping in lv1set_section(), and then reused
> for a different IOVA.
>
> The current ARM dma-direct implementation does not perform cache
> maintenance for DMA_TO_DEVICE unmaps, so no functional corruption was
> observed. However, the missing dma_unmap_single() violates DMA API
> lifetime rules and leaks DMA mapping state.
>
> In GSC conversion tests, the warning count dropped from 240 to 0 after
> adding the missing unmap. A debug kernel with DMA_API_DEBUG enabled
> reported no DMA API errors, and the same test workload also completed
> successfully on a production-configuration kernel.
>
> Fix this by unmapping the LV2 table before freeing it.
>
> The code and this changelog were generated with Claude Code (Anthropic),
> a coding assistant; I designed the experiments, reviewed the generated
> changes, and verified the results on hardware.
>
> Fixes: 5e3435eb7e1d ("iommu/exynos: Remove ARM-specific cache flush interface")
> Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>

Reviewed-by: Marek Szyprowski <m.szyprowski@samsung.com>


> ---
>  drivers/iommu/exynos-iommu.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
> index 0bca3662fdc2..0d2e2a7986bb 100644
> --- a/drivers/iommu/exynos-iommu.c
> +++ b/drivers/iommu/exynos-iommu.c
> @@ -1182,6 +1182,8 @@ static int lv1set_section(struct exynos_iommu_domain *domain,
>  			return -EADDRINUSE;
>  		}
>  
> +		dma_unmap_single(dma_dev, lv2table_base(sent), LV2TABLE_SIZE,
> +				 DMA_TO_DEVICE);
>  		kmem_cache_free(lv2table_kmem_cache, page_entry(sent, 0));
>  		*pgcnt = 0;
>  	}

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

