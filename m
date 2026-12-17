Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518146;
	b=RdQWzX9xjR27kX4clhbf6QTZIF9QKyL/G+2dZg/eNlLdo3g31nQHEkqvE6hqdePuJRy6
	 i2EHYDJ3qN3kmQrI18y/UgtZub9AXb4c6/6ULPwWw1gM9OAJoHi+gfGIC1zC9KlR8vB7B
	 KorW3kixEH2gotXRP9Eg63OXmwCHNsDcCwQM5rNa3k6st8bbMeyaqcHvDhTF2OQ2cRXLn
	 iPn10KDhzxUAW0cl8DbdxJ+k/92GL0llNpLUUC5s5GltPWjJceBz7/OgMxxnkUs6r43yl
	 Z9qlya3hthhmJeCmRCbeBBrpddiKuQbLwUR71UpmVt/v5E0323xdp4JqEpq0hMNie+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518146;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BlrRNE0XrcMjNufy1391gVACXYlYOkB366bo/TMI8lg=;
	b=ml9KydldpyPv1eLAXZGx1LU4sy1ttVfwpkbb1vlJVNNUzIvA0bFFwGYP43HX0YHRlwMf
	 6aM34dU1zQMcQRUcdFObKT31ms3R9R++YT+ygYl9+SVJCyeMJrie9JSRU0zK4OsWl7veU
	 dBzfD2xAKTOdtRkVET/skGbeTQwo3Gmr81iph5680SUUKEDZbzdhpAG/OX7dm4FAIYepC
	 i8TckpAx2nxnpPYCL5zTYCdriDONQwC2kxzBOXskVI3Tw+Sxp12h6dw+5i6RGEQx1p+qx
	 qKzy8yu6pwG94YeB1mdEFF3kaqgqPrisC8Idy2pPjXCix+NdUjNPRcMZfWvAGhmGmOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tVB7etCi;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57A48606A31D
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 14:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57A48606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tVB7etCi
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E4A2E143D;
	Thu, 17 Dec 2026 06:35:41 -0800 (PST)
Received: from [10.57.35.237] (unknown [10.57.35.237])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6B57B3F628;
	Thu, 17 Dec 2026 06:35:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797518144; bh=gcWXtii/Gb6QqQiZEjhL+/5YmBIUB2pji81904RawmA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=tVB7etCiR+5rQi2bVKlIjBn4f70PU40NPLv6d2qF7nfywImEM4Cwwa7nVj+45U5oi
	 Ei3RfloNFqgjmDIJiuRqFdjVjihAclU37l8krG1kWcMFqS/UbJlBaG/SQW2yqk0pq9
	 QoMqtD9ZuK45U9rZNuw+vXQegdnmsrl5a4E9hJr4=
Message-ID: <9af96131-0176-4c99-8a55-5b9b5b423d9a@arm.com>
Date: Thu, 17 Dec 2026 14:35:42 +0000
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/exynos: Limit domain aperture to the 32-bit IOVA
 space
To: Marek Szyprowski <m.szyprowski@samsung.com>, iommu@lists.linux.dev,
 linux-samsung-soc@vger.kernel.org
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>
References: <CGME20261217140815eucas1p27a72b1bf03ede0347600b4f5fa35bc7a@eucas1p2.samsung.com>
 <20261217140809.2272447-1-m.szyprowski@samsung.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261217140809.2272447-1-m.szyprowski@samsung.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-17 2:08 pm, Marek Szyprowski wrote:
> exynos_iommu_domain_alloc_paging() sets geometry.aperture_end to ~0UL,
> which on 64-bit systems allows IOVAs at or above 4 GiB to reach a driver
> whose page tables only address 32 bits (sysmmu_iova_t is u32). Because
> aperture_end is ULONG_MAX, iopt_table_add_domain() also skips reserving
> the addresses above 4 GiB for iommufd domains.
> 
> Such an IOVA is truncated to sysmmu_iova_t in exynos_iommu_map(),
> exynos_iommu_unmap() and exynos_iommu_iova_to_phys_length(), so it
> silently wraps modulo 4 GiB and aliases entries in the lower 32 bits of
> the same domain. This can unmap unrelated entries, corrupt translations
> or fail with -EADDRINUSE and kernel warnings.
> 
> Limit aperture_end to the maximum value representable by sysmmu_iova_t.
> 
> Fixes: 3177bb76a8c5 ("iommu/exynos: Implement DOMAIN_ATTR_GEOMETRY attribute")

Technically,

Fixes: 740a01eee9ad ("iommu/exynos: Add support for v5 SYSMMU")

since at the time of 3177bb76a8c5 the driver was only buildable for 
32-bit ARM so ULONG_MAX wasn't strictly wrong ;)

However by now it's not like 3.6 vs. 4.6 makes any practical difference...

Reviewed-by: Robin Murphy <robin.murphy@arm.com>

> Closes: https://sashiko.dev/#/bug/linux-84920b6a-a6ab-42b3-b89b-e31bf39418f8
> Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
> ---
>   drivers/iommu/exynos-iommu.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
> index 18a5360081ad..5c2b38082ec9 100644
> --- a/drivers/iommu/exynos-iommu.c
> +++ b/drivers/iommu/exynos-iommu.c
> @@ -962,7 +962,7 @@ static struct iommu_domain *exynos_iommu_domain_alloc_paging(struct device *dev)
>   	domain->domain.pgsize_bitmap = SECT_SIZE | LPAGE_SIZE | SPAGE_SIZE;
>   
>   	domain->domain.geometry.aperture_start = 0;
> -	domain->domain.geometry.aperture_end   = ~0UL;
> +	domain->domain.geometry.aperture_end   = (sysmmu_iova_t)~0;
>   	domain->domain.geometry.force_aperture = true;
>   
>   	return &domain->domain;

