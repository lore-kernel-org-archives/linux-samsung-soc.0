Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795948209;
	b=DNKJz5bhueEecXc97jjJQRFVJeVXmpz7bkadYcTGE+CUwK0Q5WRxIyQxRPbMhEFE49CM
	 L14pMYdlOXO+NgGDZf3T2EfQTXsaSF1B+ssmF1+GW0Qq9AnQybJhExmt1MaxUgenkA7HD
	 p2gbdREcT1D26AKtk5Wjg5bhNXtAy9fze1mWPKp31wnYVOOjnpLUz72OrVYseY/PP4Rm1
	 X/xUT83Pxe6fWWmXSpjjH4LmLSfOMPHQgOxVZ+W86NLlMQvKle9KX57ChhEtmtJ8+mmP6
	 fuzp8+K+xbW/H8u8PUc3ZQ1Uvs9L3wg8+dtFg7lZj+p+n6bDiUSPOEXYiNSf9QN7GIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795948209;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=JmnPRgwaVaXBLrdVfTFdtYckV+Z92MHI1rhgiLeDxoQ=;
	b=L5UXMF1QZDZZckx0Ylm1iaf9catP2PWZAGIeG7LIHVHYXH4tD2h+S9p+viRighVs96y/
	 Sbf80cLOR4iWjbnqJgPA3AsbJ6hWBhqt9dZCsUWX+M/EtEbf+irJAvG14kdjL7KTNMbn3
	 CgQ5YG+aAyYC8Ip2fpPvy4JgBcUELgMrveymJ6PHSMSg2jNCyy+zWrmU5s1cYhJS4+wf8
	 Hh/KgbSVZZky5NwY/nf+ypJPASiGjMYXXjeDXdavneKB6kQheU62F6E7jDTxhjoTsV9Fz
	 ZilSRNhXoyQSla8mCFOZWVF6xgB4pCa5hJfFvSoZM1V+ETyQzIA/5HVijWU19b1/ykA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mveceU97;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F747606A327;
	Sun, 29 Nov 2026 10:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mveceU97
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F35DD1F00897;
	Sun, 29 Nov 2026 10:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795948209;
	bh=JmnPRgwaVaXBLrdVfTFdtYckV+Z92MHI1rhgiLeDxoQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mveceU97K9JpDlAqMh9REDXFtuZhcwsnHpNKM2Fb5fzqkrbMWxXpvwKgaJpWxIzOl
	 aofYr7KDLtHviIXxr34rC/ErhKZpAu8zZRNYzj2xRa3+0n/XbVYZMExMILN9ZjlqeK
	 NNJDJcZpIwpW5iKQhchHF/EeaCluk8G6pIJ02sIRAkoB8w9CGJtX+lLfpvCFV0SUdJ
	 d26ntr2iv428Ua7MihBflqnsWZ+0QY/21RcbfWJ1j+BFy/QJhHL74PVZKVRpkSMfnt
	 8AttokoHbhXbExbg0ZVey+HXP/I6MxeyUTnoHFpAPSq9pxq0gglJ3YfwIySTWAlivS
	 BzjhQLVoGCcyA==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261125-gs101-bc12-completion-time-v1-1-8fed7a3a7f43@linaro.org>
References: <20261125-gs101-bc12-completion-time-v1-1-8fed7a3a7f43@linaro.org>
Subject: Re: [PATCH] arm64: dts: exynos: gs101-pixel-common: add BC1.2
 completion time
Message-Id: <179594820278.59682.17132734628635849725.b4-ty@b4>
Date: Sun, 29 Nov 2026 11:30:02 +0100
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev


On Wed, 25 Nov 2026 14:22:26 +0000, André Draszik wrote:
> arm64: dts: exynos: gs101-pixel-common: add BC1.2 completion time

Applied, thanks!

[1/1] arm64: dts: exynos: gs101-pixel-common: add BC1.2 completion time
      https://git.kernel.org/krzk/linux/c/9fc107eb98607171cc06f6a0cc429c73ed285e33

Best regards,
-- 
Krzysztof Kozlowski <krzk@kernel.org>

