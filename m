Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798879896;
	b=jG1L0HHmlYNfgRIvXLkCNJVz74FNd/WRhcSgmKR5K+hDBcfskiZsLHbeM+GvbvnRTqDJ
	 Pjx+HGvzQhVbJfaQ/Xh0CsOcPVWZ6Uaf6Ja1+6tOJM7OcmaCAH+xREbI1+lJXywmHTshg
	 U46nN3Rst0cllYX+ss6JXPT/pziYqdGubhvLQtX21+otIK+uQZFKgJ2gIakYehwZACxP1
	 oLgA6ev8T+pIU05DAYHivrRdFW/1iUOULcg1wzAR+zC8kk7goOh0NcRWbbJSKZmDEAEa0
	 0u0bmTLtRD/582hSsLjeYB+iPUh/GHZ1mRoekqIVr+T8NI2Rc5VtW4JaeIfl/L1L+tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879896;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=zzW0pdkXqwIhoYTVkMdhMibPcmdUxvXvWexqczWfEwE=;
	b=4BEgnBSUJtQxTblsHf6odsvv6JXYmkOvRzdakSmoeh/f6XBPf5VddCwB8aQOdL+/5Eza
	 IOHo9rNWz8szI5iRiZ91CvA+JWgpMhbwoUnFscF4LYLGnQVoabDFkiCkFzpaxUVQ+cJZA
	 USJPJzlMoTpShdhrDd8i2U+wyseI70Iv/uGpmjdKsrRU+qFcYpssaQ3DXVzh9oN573Xrv
	 RUJYqgN/C7TfRQv9D/ODumxISUA0cadynIAjipF7zNxL+91FrUp2WE/dq+bYHgmOcVc+u
	 1I7nnlR44MPqSSWLgTX6O8OpW0SsrnggMkIQhYTngt8in1K9GSIDtBBWhUXdkg2PVfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZL2clsHs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D5D606A31F;
	Sat,  2 Jan 2027 08:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZL2clsHs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 740EA1F000D0;
	Sat,  2 Jan 2027 08:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798879896;
	bh=zzW0pdkXqwIhoYTVkMdhMibPcmdUxvXvWexqczWfEwE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZL2clsHssDXeM7OMmKINZaTzjAlXu/68XfCIiqIgzEWQ+SQfcC3uIqlIKYa4r0kRi
	 2YgNpEfifNqXJs907pxGcGJ4sIUjgK1X8sZ+e4xwhYiHN6U5sFiRfl72Qmen/gwKDI
	 BlSbd9166dI6AedabtQ1abiCmeVx2m2wpbMAxQXlun95wEbjtU8FJ37u5JpXh2+AXo
	 HAdIrSfXHti4WZUUYgBWbivE7zBpUeeMuLd2cIjQA9HF+2wS5w9W1f6wcBIJinCWlT
	 DgHUnJVuhYATMBZKW9XUmIX4oNBczjKBu0XPDgFZ4ZjD6juIbsJMzvM+fbiV7CytpG
	 hpZanMFoHgGsg==
Date: Sat, 2 Jan 2027 09:51:32 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Conor Dooley <conor+dt@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v10 2/3] dt-bindings: soc: samsung: exynos-pmu: split out
 google,gs101-pmu
Message-ID: <20270102-therapeutic-quaint-macaw-3bbe9a@quoll>
References: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
 <20261228-b4-gs101-pmu-bindings-v10-2-7147996543f4@linaro.org>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261228-b4-gs101-pmu-bindings-v10-2-7147996543f4@linaro.org>


On Mon, 28 Dec 2026 16:46:27 +0000, Andr=C3=A9 Draszik wrote:
> The google,gs101-pmu binding is going to acquire additional (pattern)
> properties that do not apply to other PMUs supported by exynos-pmu.yaml.
>=20
> Split google,gs101-pmu, along with its google,pmu-intr-gen-syscon and
> reboot-mode restrictions, into a separate binding file.
>=20
> Omit the following exynos-pmu.yaml properties that do not apply to
> GS101:
> - clocks, clock-names, and #clock-cells: specific to the legacy
>   Exynos3/4/5 PMU CLKOUT provider and not used on GS101.
> - interrupt-controller and #interrupt-cells: only used by older
>   Exynos3/4/5 PMUs acting as a wakeup interrupt controller. On GS101,
>   PMU interrupt generation uses the separate google,gs101-pmu-intr-gen
>   syscon, and wakeup interrupts are handled by the ALIVE pinctrl nodes.
> - dp-phy and mipi-phy: already disallowed for google,gs101-pmu in
>   exynos-pmu.yaml (specific to older Exynos3/4/5/7870 SoCs).
>=20
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> [...]

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




