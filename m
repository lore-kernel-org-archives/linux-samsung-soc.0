Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840993;
	b=e1KlLco3p/kyAp/t3gGnwfglQ/6Bzq9W+DxLo+fbFzUDYdzkpADBr4s0qhMjuAV557IP
	 GPBsAXqrVzU7KiviQ2+dHu0NL7dXfmRI3ZOGRJcju3kbUWmSdXgdMbbMgVn4gDdrKVpEL
	 aqZXeHR7gREgYovisI7pibJkM2XRulDKycYYz3BDQKlbe6xoBvhFWgl0WF2kBdQqd7x4K
	 8No7msPKq+qdPxN3jUqE49MlJwedORWtr7Iqq1ulGWCjgPfIH81ZgtWfNN7FTiQb70g8A
	 +ASBK2UGIiQStz/LaNoWSClamf1O1bb/XfGF3ir/yVt1CfaQXJqc2Eqxm8MbXCVcZLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840993;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OJ6cF8s25wexdSjktVxBxypttvZ3jfiRYD9RaSVe2fU=;
	b=ivWe1pPFOQPidvB3fuSjwTC1dHZzSuVRVE+fCu6GbHDOYenFjdBOG4X+k7Pscnx03AtR
	 EjrkjW5J9xgAhX3K5H3UWA6yqRb97qq/ohjghi/Jzx/RIna2b7m7zfpJQpHE9F8JnvqX6
	 FTH1ZEhwZPwjnKl6jns1eO12shCbnqDup+2ilIh5f964OxthVCjMZvI9SA1fVHo3QCFrj
	 BrvTtlKnqSK5OULuCkl/gJ+AON+BCV14tMKiqT5QKhyoOpXfT0Z1NHfyrVxlSw5C/bDFM
	 sWUHomvsoTsS8UQ6ADubm5X0JEP1ZFQwAl3r4Rn+1e44l6updC/y/WdskLzuFi/N7MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXWaksKn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB9AC606A31A;
	Mon, 21 Dec 2026 08:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXWaksKn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA2671F000D9;
	Mon, 21 Dec 2026 08:16:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840992;
	bh=OJ6cF8s25wexdSjktVxBxypttvZ3jfiRYD9RaSVe2fU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MXWaksKnpktf/dBsWR0fc9NTE9Gv54ZmjVeau6oks3T9pyc+a9nw+YUe3xbeb5bXb
	 I1NiTd3phUty75/50tFHTYsDkHycOk6F9CiVH5l0dSQ5HVV+Ql0Ukal1pCZJCKokQW
	 k+MLaUQE5qR89HO26mW6Z8pIvUZor4QKhuvH/T7fojzGS9L/qBUSexo3RJShXuugRS
	 ZF0q/rp8uIGPHYkdG0q8kYFYfUZRgxXlV+y71jzE8F6Z/xuhotdo+j4OM7/7PtYUcO
	 uon2PiVqb2JV/hqIs7JhNGhZXU07388IGwwVSu+2J9rh+bbgNS/x0n9gwgrNAHWIuY
	 EuMvBuPtMq5XQ==
Date: Mon, 21 Dec 2026 09:16:29 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: robh@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
	conor+dt@kernel.org, krzk+dt@kernel.org, vkoul@kernel.org, devicetree@vger.kernel.org, 
	neil.armstrong@linaro.org, linux-arm-kernel@lists.infradead.org, 
	linux-phy@lists.infradead.org, m.szyprowski@samsung.com, linux-kernel@vger.kernel.org, 
	alim.akhtar@samsung.com, mani@kernel.org, linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v3 2/2] phy: samsung-usb2: Add Exynos7420 HSIC support
Message-ID: <20261221-didactic-naughty-bettong-89c3b4@quoll>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v3-2-e13d378aa7ba@gmail.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-2-e13d378aa7ba@gmail.com>

On Mon, Dec 21, 2026 at 12:35:12AM +0000, Jiang Tianyou wrote:
>  static int samsung_usb2_phy_power_on(struct phy *phy)
>  {
>  	struct samsung_usb2_phy_instance *inst = phy_get_drvdata(phy);
> @@ -36,10 +68,14 @@ static int samsung_usb2_phy_power_on(struct phy *phy)
>  	ret = clk_prepare_enable(drv->ref_clk);
>  	if (ret)
>  		goto err_instance_clk;
> +	ret = samsung_usb2_phy_enable_clks(drv);
> +	if (ret)
> +		goto err_extra_clks;
> +
>  	if (inst->cfg->power_on) {
> -		spin_lock(&drv->lock);
> +		mutex_lock(&drv->lock);

You are doing here way more than new hardware support.

Best regards,
Krzysztof

