Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393156;
	b=HRI9TsgQy+rtIz0NN6hv6xJhXATvdSrgu84uwYoYuLcraOhDIHpk5NjGrm1HoGRnrkOc
	 ipOR+bwCQ5u3cSK7XhR2yurPiZ+54EG/POniR5TpSynSsHv6qflyuEq7b9n4VF/PHuOoa
	 KmPFty0zFy9rr81HIIvS0NZ2OLPHdEJpere+FqcOfvEvgBhSylH+o2BXrmynM2Bthjd3r
	 3vDKQ2x6vnxq2l7rUnRX9vVXmueYb75UJLeVvAGNohxEJZCqelGwwuWRPUsd6Ha/0oNZu
	 P+sFC7ym2spiBpO/WOA6K8CL21Pflt3dUPwJ8OtRPDyZarKEvr1jkqDM6wEZgAZ3LAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393156;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gyQ01an3MhMjYXICpdmD1PTiIoILGjgdOqRXCbTjYA0=;
	b=Iw2605diQHC0fSvtfdt8aDcU83U/9w4r2A6afdZSg0Wslv8cqlT/9VrtmGKGsq/BoGhf
	 h+U3xEKMHyBoCUazWpTNvoaUZmKM3Jb2IXCfQkMfFFqtG1EaK9BS0gHepTSLXEcw8wCTb
	 x+MbsouzuaBlFsg/8v+HIyMkqtMYAUDwP5zgqcGU/3/crhdJreRPB1J3BBtXE85gc4vIp
	 NCt27RYYq2P3+ylOXGgWEH3F6+V/GsoBMdrlcBwhtJJ7VM9cfSrLje1cZ5QPrvHY3/3SF
	 JmU/F25sOLEd7/yVsuHhol6WRUw25ILPnqe8YpHUWujUyu3UmcBhe3+XwOzw8cXdRnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrPmgfmd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA883606A333;
	Fri,  4 Dec 2026 14:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrPmgfmd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7932E1F00931;
	Fri,  4 Dec 2026 14:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393156;
	bh=gyQ01an3MhMjYXICpdmD1PTiIoILGjgdOqRXCbTjYA0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JrPmgfmdLTNE+PvFcuAqVWhP7HWyXNAmfAu+W5PFOv4TnwY5grlSgjrzbtJAVtut0
	 vfsS7C4z33qSyZniK57d3MorelgX0ERa9tUKi7DNa0voIeWFaqdgsQkidj7nGCtOyS
	 R08Q0Uy5EwiSgHXUZntBRoH/aNmnh4IIUX18uWpgZMejSKwgGFW+dM7jKb3MAW2oFV
	 d24WHJgPkf6jKcmqha84OsOp8rTHw7/n2fxbZIawmB7f+EOUFXkI4a5kvpE8Jbxyd3
	 zsmigPDHGRHeJpJNoUwT5mAsR3MWm9S4vEM4BI/kvjPt04a56baW2dlY05Wq/V7se6
	 w4s0+giF8wiKw==
Date: Fri, 4 Dec 2026 08:05:55 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: David Virag <virag.david003@gmail.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH v3 2/5] dt-bindings: usb: samsung,exynos-dwc3: Add
 Exynos7885 support
Message-ID: <179639315477.2795845.674689062692338961.robh@kernel.org>
References: <20261125145458.2594179-1-virag.david003@gmail.com>
 <20261125145458.2594179-3-virag.david003@gmail.com>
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
In-Reply-To: <20261125145458.2594179-3-virag.david003@gmail.com>


On Wed, 25 Nov 2026 15:54:53 +0100, David Virag wrote:
> Exynos7885 SoC has a DWC3 compatible USB controller, so it can reuse the
> existing Exynos glue layer. It is also compatible with the Exynos850
> variant. Document Exynos7885 compatible.
> 
> Signed-off-by: David Virag <virag.david003@gmail.com>
> ---
> Changes in v2:
>  - Use samsung,exynos850-dwusb3 fallback compatible
> 
> Changes in v3:
>  - Use an enum with the exynos990 entry to keep the exynos850-compatible
>    entries together and keep code clean.
> 
>  .../devicetree/bindings/usb/samsung,exynos-dwc3.yaml          | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

