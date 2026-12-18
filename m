Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591977;
	b=ofWAB8LZB6+5QNKnhMIgcDPddK6FSr8kRhnVPyNJPXj/3m47uLJ1kMgSxM/NQRULJfZ+
	 fVjFXIdsSsSPo958Lu6P/IAqOoW5Qyp3zeXyng14rRzrXLDGODaDUrBH4XtLwqP7QqCld
	 672kWQMOrZRLi7Wn2chUB34gEgMTctmZZQam2prAUj98P0U5LxiaHZ57d17Xk9KFO0Y+8
	 Ej09CwpB+fX6bCduCVxO9txDim5FSje9ZM1q7ee/dp2h45iuaPJX6Pe7pUSTsk10LLvtu
	 /UhlNd7aCvFRiLSNr7zBitz4nSe//IEqocMYatD0+oJ9Mi+Q+fuSvQ1Q5IYfnhejqVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591977;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=qtgjiJwwF4ooV1gWVeUjKGpV8ykmJkkpQYVfVTBJYnSZtTGobbF2Jdcs9rcVwDMl8N1c
	 xwjtdjt4gB+BkqdYHZPDQx0Hsw58vXCz6uQZ6wQ40AstF/cnon5ImuxnbQX2qnvEa5DA7
	 Cre4ZkharVeup6eLjNH62izoiEYSP0AOCduVx020vuchpzxqm1pSeHSquPF/s4iVo00mx
	 /vt/enNN3ZIM2rcKfhgo9oK+vDnKEOG6R3Xk60+wQUm3exxf8pbMyQRg3Qon8bdlvOiFN
	 YOwjntaFpGgahzSOJiVI3QJ/nrGQ0bgouYzE4xGqAMGa0Mn3+Vhe0oiankqZHunYBQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8E27606A32D
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 11:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E27606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p200300f6af176eeca85422142dbe77b7.dip0.t-ipconnect.de [IPv6:2003:f6:af17:6eec:a854:2214:2dbe:77b7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 7AD6E1C7F6C;
	Fri, 18 Dec 2026 12:06:10 +0100 (CET)
Date: Fri, 18 Dec 2026 12:06:09 +0100
From: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: iommu@lists.linux.dev, linux-samsung-soc@vger.kernel.org, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>
Subject: Re: [PATCH] iommu/exynos: Limit domain aperture to the 32-bit IOVA
 space
Message-ID: <ayUTl2uWmPRQApl6@8bytes.org>
References: <CGME20261217140815eucas1p27a72b1bf03ede0347600b4f5fa35bc7a@eucas1p2.samsung.com>
 <20261217140809.2272447-1-m.szyprowski@samsung.com>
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
In-Reply-To: <20261217140809.2272447-1-m.szyprowski@samsung.com>

Applied, thanks.
