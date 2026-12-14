Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262713;
	b=dv6enwzfe0J1AHIRb4YP8MOBYPDclC+rpcYy0dKLLmCI7mx/xt0L53N0D6tOkmwQrpAk
	 Vy+kT6B+LzVy2dz/CLBQkomiklG67j4MsaR0YPAAB+OBfcN2fE5Bu5Z5dXRHeEltZKgxd
	 rkZ9HmGzGg102vGdGQAg68l71sNoMx19fiUnK/D0WEnuFvJQxVFl99WW4FBVH0ykKIdHH
	 /jy30/T/KQ9mB0wwAC8pgk0i2s7741vZlZ7EO/pUsliuwriG/XzHpDw9ch6FTiQLire9A
	 rmTrGv0YAJ5xvmz5LekP1LMIgp0UWqtRwV5DwCzc2Uw2DJ9P0NX/HziTtCT8sbAYnMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262713;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=2gtoJUVMdnEYCGlVjB295XjqTyHf1gHWzY5MbKqBShxO0CoMJaRDbl2oTeYAAOByp11K
	 VD+u4IGEgCLrZUNGM/kSa1uCMbj1HxkG8gm1MtJ9dZf93R9nPj2AVHmwsNSJ2Mv49SR3I
	 DpBKRhNd2OAYMj9g5fOfkZ5c6UtyONQPu59ue0Fyn7Cky74j9ipmncNMQxx97KY5/dZXn
	 XatYl/MpqqVN4CtXg4rhS64++uNSmG71xNxdCI34tUYl69iqdf1Md5Z0wYeqWLp/ElV5s
	 r5wqnFE1i9Tl0Bno7BywnA0yPLi7JCpLQhu4Kvg7VDXO3Gm7Q9e+Z138FqfQvU/VOLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F02B606A31D;
	Mon, 14 Dec 2026 15:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F02B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p200300f6af176e00aca6f55f8ccdfea3.dip0.t-ipconnect.de [IPv6:2003:f6:af17:6e00:aca6:f55f:8ccd:fea3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 25277242906;
	Mon, 14 Dec 2026 16:38:32 +0100 (CET)
Date: Mon, 14 Dec 2026 16:38:31 +0100
From: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Young-Jun Hong <nirvanahyj@gmail.com>
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Joerg Roedel <jroedel@suse.de>, iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/exynos: Unmap freed LV2 tables in lv1set_section()
Message-ID: <ayANbzUI29XXVArO@8bytes.org>
References: <20261212035442.4048322-1-nirvanahyj@gmail.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212035442.4048322-1-nirvanahyj@gmail.com>

Applied, thanks.
