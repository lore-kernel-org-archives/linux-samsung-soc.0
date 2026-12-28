Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469529;
	b=DmaSUjDGp0J0KyfW48wEMd9J7i1LmynXM+IGcliOBlihgsVH8G0nXBWfPOCMrxj1GKOd
	 MPcOOTQleREBnNXFzK10AsILcy/uXbxWd3JoUoeiuOZ+yEWoOT7vvb3gPTV6a1rSX83Lw
	 AAZN/Sm/Kb6SF7bM7vTaW0KyCSqmzorcsvJrEVPD7Jf5dzfKozXYJZAv5sKFyypnTiOF2
	 q/oCpQm0gK6YAjJsT8nIqxr9+u+DlpcGCg5KpeDDHTJcEYjBlpCUaAO0+7PuaSD4m2Lc6
	 qyRlu3scEQQtpPG96PVkW7q+2tPP9FkFPcpmJh+Er25xIN1bADSEK8g2/expoeuSf1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469529;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FUMhbCsGoe9wk5oh1AEkRPfdSQ4P1Cahz4RSJVddaJ0=;
	b=CKeAeu1pKivbcPAF7NyIeVehKzC7JvxC1Lx8tXQ5zo78p2XR5PBM+8/BpeCzMoVUfeOJ
	 Jxt21bT07oeT7cNd8UAT7UbGEO2rYpdIeqTDha2XGDBKEKqVSgyPRxYr0ETuB1uwGGe5e
	 /T9Q/3UWyAn6kI4qij/dDLzcepePCCLSjRLwsiQ5G8H8nObSHLS7eIXqheN3Pt24X+gM+
	 PxFfXt6kFjSEuXpc3LWS90/BSof7FOdiYx6UdkJlSiUMQzL/ERetaxqbpDt1SqxBNjvFh
	 HqeUGJlWZTC2bz/5MJKA7W+ajZkqAGkJpQm3rhHVHxyNYafJuG8C1TihZsIr0Hl7nRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m/QtjhBF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89137606A690;
	Mon, 28 Dec 2026 14:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m/QtjhBF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BF201F000E7;
	Mon, 28 Dec 2026 14:52:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469529;
	bh=FUMhbCsGoe9wk5oh1AEkRPfdSQ4P1Cahz4RSJVddaJ0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m/QtjhBFhS4WrZlq9p3Z8YueCzkvHJWU0QFLIEjGqPHfayoFSDPpoDzONVndOblWl
	 7BR+TrErn/D5OG0w1LDnsNFgQDn7SAN3pF/3uqx6gvTSJj7zJmr6odvUbrhdzM7lX9
	 cIOsw/LFEa/PfJP81GMQ3QFN6TvWh8cZx/zHg212rS6LfsOaK5fRS3UWrdt2nk+HJa
	 vfAHqJ7QncePd2/iX8M+byTcE35XQ06wtnvSLgEb/1rjoudjOsfT8LCStqIaW9COS7
	 vqWYdB2+/el0LYfQuANjOBYnQMIjE5G6S/Jq0TwVNI4BHBRlUdcCQ8hzJhj8g34NXN
	 auQetOp0fZlXA==
Date: Mon, 28 Dec 2026 08:52:07 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Sam Protsenko <joe.skb7@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	Brian Masney <bmasney+clk@redhat.com>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>, linux-clk@vger.kernel.org,
	Stephen Boyd <sboyd@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Subject: Re: [PATCH v2 4/5] dt-bindings: clock: samsung,exynos7870-cmu:
 Remove define with number of clocks
Message-ID: <179846952709.4169706.11741189941324759537.robh@kernel.org>
References: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
 <20261222-clk-samsung-nr-clks-v2-4-331151a43e79@oss.qualcomm.com>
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
In-Reply-To: <20261222-clk-samsung-nr-clks-v2-4-331151a43e79@oss.qualcomm.com>


On Tue, 22 Dec 2026 16:18:16 +0100, Krzysztof Kozlowski wrote:
> Number of clocks supported by Linux drivers might vary - sometimes we
> add new clocks, not exposed previously.  Therefore these numbers of
> clocks should not be in the bindings, as that prevents changing them.
> Remove it entirely from the bindings, once Linux drivers stopped using
> them.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  include/dt-bindings/clock/samsung,exynos7870-cmu.h | 7 -------
>  1 file changed, 7 deletions(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

