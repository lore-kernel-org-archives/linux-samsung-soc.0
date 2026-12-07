Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632714;
	b=weLwDeXz3RppJHxUQQp27F1njMcg4ke4OTPWjplNtq0PobF34EuQGwLPRUwHhiVGD36z
	 3srP8QlbNjjPgZQynCS8yLmbvOTPuJc9hDfCuBEV+CmFVngFLp18NGsFbWStZFi7zzwpV
	 ohfi7od2UUztJsYwdDWr8hU79ikPPKxyvY01x7XCkecqfRCW9LSIMl687/y0Gp4NQz7SP
	 xZr+NAHNpIsZrP32swsYNiv49tkJzG9KTKQ8ZqDywwyQfiTYMiDk6VTA/m9RWJu0Qaqaq
	 phGCbh5wYhdcMB9iW2gLadAd62QINzQutt6fBH2n2Hdeli1dbOOmX+FGSEb0Ild3LsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632714;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=2Zo7uEKBw2yzz6ztXHMiP1xwq7oOCv8yghd8VuPn/nY=;
	b=F1evnvKbBqUgRCdb+B4p/lRdWSKYjh9DRsQEi8b+LIXDBkx9RVyAn9f1OtkyevYWGqSm
	 q+mnv9CbALe15I0fTRgCpRtPLOWqwUiJXEHVZQJ9hZ48UID1kSy6dJic9JbDjiTPSazN9
	 Z0c9hKXyueM+Zn4INIMXxChCBsjDQMOE6ZKiiQuR/0k+85q3AT/958qzYvA2XAX/FytTN
	 dx4tnKfvfXs7W4GlTvIODhHzQbVsoS+/l0KpyktPprQHYOV+wVMdCcnJysOuaxI7WUJfb
	 VR/kVsuMYilL0rbBGTK/dYNGhS7+NhqZDY2vKnFy2Du1O28xOQNBlrroh9FU+Z2c6aQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=lS350zJR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.18
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013018.outbound.protection.outlook.com [40.107.162.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C6C2606A6BD;
	Mon,  7 Dec 2026 08:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C6C2606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=lS350zJR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y0f+hnD0KZZMmulKowm+Qv0cCBrZGNU9kxPC8P46a5hp0s4TyDcZlhnE11aRHprivoVK0ySTihdlHb0Bq0W8OfEt/igjzVZbzTzYxFfVZbRmRFqTdxFr8+pxF+IGuonL0ZzFlzynJiruCDyPaoFdYaIg68Jf/vJcY4HCvApQCf1G3b/jIjzI6wUpD3PPt26Fr+lcZvU/myHKvXrW+XmQvTsIansndeykZTr3nLr/yHgGwr6aWDZTEqJfLaooBXSkmxGW4tlFlfYlCVVl0XU1xWCW0+iKXZ4SYrOCgEILN8swqe/1srFxaHpeqA+VDeTzq72j8TRuHHIpQ1KlyyZp9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2Zo7uEKBw2yzz6ztXHMiP1xwq7oOCv8yghd8VuPn/nY=;
 b=ycSe8oDSZCPIBwHqvXX9y0AMQK2oo4fkhudo4tvZJwa/DuIoSHQ4XSnDpi+nivczEm0Gn51vzaBksFx7dCzpPILMwAkFEl+OSjjZOR7PnSe7kRY1xNoWx6jPVFe0qZxv+FrYAWA45QfA1gPSeKg34j4BaqvWSxveC0sqfs/cMZRjcHnvALX2tdJ2T5Cv5FTCOulTYGgIVbZPj09Wp/fMaq1mk5MZiMlPbkaDfJDOzvsdTRYCekQt/9YIgfaSUOQDb7eyWUMFR5Lgfl2vAu2Gv/65nyDI5Mg2tKB/VCy0/OI+PoY2gWkVzVW4+k32bdBjax3qhWOSJQX2PuOOyI/mpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2Zo7uEKBw2yzz6ztXHMiP1xwq7oOCv8yghd8VuPn/nY=;
 b=lS350zJR061f/WLc7oJQWc/2eoqdinoK8+fzAzlSlL2ObXPFe5nKQtVUEl2PfU7eyrB9fKg8ty//kuMRmfzTseuN1q4++EWvJ6WlcDbPvSti61TutVzFNkGVlrTdNccUF3+S+/nZAxTiRt4yhN/250/DCpzmGp7YY2Xz6MXRNcI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by DB9PR02MB7844.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 08:38:30 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:38:30 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:33 +0100
Subject: [PATCH 20/22] ARM: dts: samsung: exynos3250-monk: add blank lines
 where applicable
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-20-d703c6e16ec3@grimler.se>
References: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
In-Reply-To: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2820; i=henrik@grimler.se;
 h=from:subject:message-id; bh=+HxabB+kL6lopAFGSpzMYjDJFPTAQutder0D7H9rBnY=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrFnBMIRUCF1qL2pVQuzfDyQRgaU6gg9zZ0lhor
 oSHidiSwIyJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxZwTAAKCRCwB25JC3Fh
 a2U7CACdMmRtzUcTUdEsVj4dolKA0cnPyFxg3pTokvixEDqa0t0TJ+6tJFNq8V347ZWVmE3yWKy
 girKyN1MiZBJgSG5F+VTz3BC9qeJh24Jto4uWqrFOF+hHmiyU5NnAr3W0zKicHirNJPigyZXmwh
 203qxsnLsFRzGvx2wfqNmU8JlTi5j/QJY95QLXKQ4MYlNILe3Vt1Tbo5YSIClAAL0YeKdR+pEIY
 KFwZoBBuivxGikOmvRgZD8vfi8OvKpJntkSjRYFfy7Gnc7t+S6cxaDKa9DZrxpD2BcR/HbgPlcY
 NJUH3unns+MDRms+EtYzLywGqh13njRwQsHx2NnCranppsfz
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: GVYP280CA0011.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:fa::14) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|DB9PR02MB7844:EE_
X-MS-PublicTrafficType: Email
client-request-id: 708cdde0-5c0b-4fa4-b56a-1b5e95366624
request-id: 0433b965-5cc5-4edc-6388-08df543d788c
X-MS-Office365-Filtering-Correlation-Id: 0433b965-5cc5-4edc-6388-08df543d788c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|11063799006|22082099003|18002099003|56012099006|10067099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	uwq3yurHDmsY/BzLIAVHstZVrtCVtyKxE9WjUlY49brOxYWvfLuU3J0KBbCQPB85wzAQSjRsTKAIZzHrJhqCfbikKKcm4+OUlVCT/sH33fbp/Mt7HQxpTS9b3bNV0b+hAOmkvYAtD/aFVa5d4JDms4U/y2Gt/AZP3p46UHZYvEi8F+QLS7y3gmzgappj9U3bCicN9sFP2/ykpWDpgDGpUF66HW6BKKhTDwFeVbH7j1zuxLcPso4pTUraa0xGLBw/gAJymH6ikYnB7BuBN9+5J6hIYR9BLZzwwg7GKWvHdi0I1WrvIZy92lY1Ecz6n0wrnjzguSWT6RHYwmzi4ZVvjgUeRKpyogJku5qlZeADlzS7BS495PJvvFyoDLcWz6bO/R2kzDJfwpFKDIeDdpWYHMmxJoaAKwLLyJ+wnPqH4DtLz76+zIzmfm78hxcMk2wQMWyLdAzWls46yUSWyFM1Jnw3cN5aIeF1d2tHpXkmTUkUFscSI7KawJkTLXXyoFabQYL4PUW+C9j4gKkcmQeZubA6squp8ZAgVjTZM0COj4tvk45XU4mr1qBcD6Z4uAhfvsGy6TjwBRHW8IdZgHtOQYRH6xyRQCBTfXhH5hW8dlhhlQvnt5O+T0EjBAh5JCXRn+7CWlCd2npJhJG8jQ136Fp15PWM2IjksWT6wTLs/x8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(11063799006)(22082099003)(18002099003)(56012099006)(10067099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S1NRR1pyQUIxV2JFR2o2UFAxR1Qyc0pQWFFUdUl0TS9YY3BXcUcvUVVIUWU3?=
 =?utf-8?B?Nyt4K0dVY0NtdThkRnFObkFkM29mMWF5OStJbzVqVTRyMHpBbENtZDV6L0Na?=
 =?utf-8?B?RXk1Rjd5NHIwSDRoQ0xjUXpmVVIzTGJEampra1F1VzBWc3Nsa3QzZEllSEdk?=
 =?utf-8?B?QXF6QllRalVVemdNaHkyaFJ2eHBxazByVlBjUUhZMDVZQUMyRjhGQTRqUDV2?=
 =?utf-8?B?R1lGNS9lNTlJNFNVM3NGOVZjMVN2RXVMcy9HcFhFZUEvNFU5MGxKOGtjdlpQ?=
 =?utf-8?B?UmZXRTFCRDlqazZmb0ZPdzBGU2s3N3dzajVuRnluanF1bVBtaXFiY2dFdzRs?=
 =?utf-8?B?emdlSzdwaGh3cW9pMkpMQ3g4OUUvR0FNcjMwNHhVQmNUOGVLSk1MMUtYREc4?=
 =?utf-8?B?NTFEaFR6VEJhVEZROXNMR1pHbWRZNkVLZ1dFcEdxNTJkaUkzUW9kUTQyTGFH?=
 =?utf-8?B?encxWm9sK0lxaGJRRjlrcEYyREtyV1krb0pLczNvcloxeHRDNmEzMW56V2x5?=
 =?utf-8?B?Zm10cnMvZUxaWjBXRnVjeVhPcHF6WWRLNEdhRFRWU2taMHV4cWVRQy9rTTJl?=
 =?utf-8?B?OEFGRm5XeXl2bGUzWS9nTEJ2TjFtY3NHVWptTFdsSHJ6L0ZkdElzdmdhTU1J?=
 =?utf-8?B?RHB5ZUluUFp6NGJtdm1VRXVHTC9zVG5Ea1A3eFJ2VkRVT2FXay92TlQ5aWVM?=
 =?utf-8?B?STBNbkNNUXh0dXQvMzBQbTJXczNyRnRyWXk5UEFkU2g2SVBIMzFnRUtUaTB5?=
 =?utf-8?B?SDk0c3NxcEptcUduZXVJVE9CaDdQenN6bGhxRjRoTm9GUUZsT1RHblBqeGNa?=
 =?utf-8?B?Z1JXc1dvdlRoUm9iY1I2bFZTbWg3UzNpUjN4dDhEVmo5L2svTEhrcDBHNjQz?=
 =?utf-8?B?QTd6Q0ljMDdBS044a3dwb1NnZ1Vxa0ZZeWZPUkxhcTRxZ3FudEMyN241Vmw2?=
 =?utf-8?B?bHpPZ0p5cW5xMVNOZkljY3V5Y2NBSkR2clZOZGhXc09KZkhPaUwrc0tmY3dW?=
 =?utf-8?B?UmlacGRJbW9hSmRrZGNxeDVHeStmbkR1eFdPUUhTeFVja1QrdkxJVjhyNXR0?=
 =?utf-8?B?YXYvTG9OUkhCcHdwaEJMTHdUcm1FWVlTQXE5TnFBZnl0bFE0MkNXb2llS1Jw?=
 =?utf-8?B?ZGIzUnZpTHVoZmdLSnJjbHhwL1lNVTY5RFhhakRZRmUwSzI0YmkwV2d3Tkox?=
 =?utf-8?B?NjIyZWRKcGlhR1BJOXdLL1RFZHlKaHV6eVVCSUMyZHd0REpONWN6U0Z2Qllz?=
 =?utf-8?B?Wk9nY255NWRkdlhXK0ZHaC9iMWtCME5ZNjgxdldDWkJGemxmbmRJN2dhcGYv?=
 =?utf-8?B?VDNqU3dsTXZqdGpPR0RqYzMvMDNZZy9MTVZsY1p1R05sbGp3eFEyMDRXSS9s?=
 =?utf-8?B?MEJ0K2pKc3RjRm5NNWxIaXVTY3YrcjN2QjVwYjhoSk9rSWRVWndna3hFaFdI?=
 =?utf-8?B?dkZkRUUwVUVuQi91a1pDcnRwU0NNaUpPR0crMDBqOGRkc0FWNitTRE8rRlkr?=
 =?utf-8?B?TWl4Nlc5WWhadkVONnpZdldXN3hHd0FvSTZsdExkNE5zd0hUMXNwTS8xRER3?=
 =?utf-8?B?NTFobnVMZ1VLRS90NHF5aDhvV1c3dzRpejJOeDRkVmdJVGgzcXo1ZG5OdlRN?=
 =?utf-8?B?cTJEMVF6L1N3N1RwaURpVTNKckVicWRXN2l5ZDNrMVpaRGNJTnFFVDZGdkRs?=
 =?utf-8?B?M2FIb1RubGpwK2FoTGRpRHkyRG1DNUVWUU4zYnRmdmJzbG5kOVJXaXZzSFB5?=
 =?utf-8?B?U0NVODBUTzB0V2NzVVJCNDZlMUwwSjZGa1c4cnB6aUw1QnRyQkJ0U3BhRUg5?=
 =?utf-8?B?QVJaSnEycWlKcDNUMGsyNEw0eFUyMlZMekM1VUJyNTVhZHRab3VmdW8rZlVC?=
 =?utf-8?B?dC9BYUNqL1lNSUkzcTVwcnQ3MzZ3UWxwbUozNERWMWJpNVIySm9nbS9pNXkr?=
 =?utf-8?B?NzQ4UnZJeS90aUpQbEU5czNZT3lUWmJ1bXZzYmt3Y044aWlWZEpCV0NHOTNV?=
 =?utf-8?B?a2E2aXNNVUhxb0FGTUJ2ciswdlhMYWRMbVVNcmp6TmhJcnZpMmd3dHhHL2NK?=
 =?utf-8?B?Y0gzbHRPaCtMOHJRK2ZlMlBueEw3dUVTeEtxNXJsYldFZXhUTGc3MTBabi9R?=
 =?utf-8?B?VmNjSVQ2T0ZUZ2xReEpXRWlUblQyRzBxVjV3VTJmWU52QnlOemZIcC9wUjNh?=
 =?utf-8?B?TWxRV2c1L3NBUEVmT3VqRzNIbndiYnNtTWVjZTFQKzVYS3BjK0s4Q1FSL3Vp?=
 =?utf-8?B?RTJ3ZXRQckZ1Uk1MMjI5blNVSDU2ZTlGa0dYSTZsWlFxeGRWZVA5eDdKVU96?=
 =?utf-8?B?U1FSYlRUdS84QXhDaW82UTNCTHBtWnZQTWNTc3puL25yeUJmV01tdz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0433b965-5cc5-4edc-6388-08df543d788c
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:38:30.4528
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: U5UEZL4hHAguMO+nSMsAAMlFl+RHYVfE85LPD+GsxefIjBBlJEAwn/It40fLbkQmyAIk3qN1W/+Sb2IQH51TFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR02MB7844

Children in nodes should be separated by a blank lines, and the status
property should be sorted last, and follow a blank line. Add the
missing blank lines. Fixes dt-check-style warnings like:

  samsung/exynos3250-monk.dts:178: [required-blank-lines] "status" must be preceded by a blank line

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-monk.dts | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-monk.dts b/arch/arm/boot/dts/samsung/exynos3250-monk.dts
index 8367e7a8e042..f4bd6b251d0b 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-monk.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-monk.dts
@@ -76,6 +76,7 @@ extcon {
 
 			regulators {
 				compatible = "maxim,max77836-regulator";
+
 				safeout_reg: SAFEOUT {
 					regulator-name = "SAFEOUT";
 				};
@@ -126,6 +127,7 @@ map0 {
 					cooling-device = <&cpu0 5 5>,
 							 <&cpu1 5 5>;
 				};
+
 				map1 {
 					/* Correspond to 200MHz at freq_table */
 					cooling-device = <&cpu0 8 8>,
@@ -138,10 +140,11 @@ map1 {
 
 &adc {
 	vdd-supply = <&ldo3_reg>;
-	status = "okay";
 	assigned-clocks = <&cmu CLK_SCLK_TSADC>;
 	assigned-clock-rates = <6000000>;
 
+	status = "okay";
+
 	thermistor-ap {
 		compatible = "murata,ncp15wb473";
 		pullup-uv = <1800000>;
@@ -162,6 +165,7 @@ thermistor-battery {
 &bus_dmc {
 	devfreq-events = <&ppmu_dmc0_3>, <&ppmu_dmc1_3>;
 	vdd-supply = <&buck1_reg>;
+
 	status = "okay";
 };
 
@@ -175,11 +179,13 @@ &cpu0 {
 
 &exynos_usbphy {
 	vbus-supply = <&safeout_reg>;
+
 	status = "okay";
 };
 
 &gpu {
 	mali-supply = <&buck3_reg>;
+
 	status = "okay";
 };
 
@@ -187,6 +193,7 @@ &hsotg {
 	vusb_d-supply = <&ldo15_reg>;
 	vusb_a-supply = <&ldo12_reg>;
 	dr_mode = "peripheral";
+
 	status = "okay";
 };
 
@@ -194,6 +201,7 @@ &i2c_0 {
 	samsung,i2c-sda-delay = <100>;
 	samsung,i2c-slave-addr = <0x10>;
 	samsung,i2c-max-bus-freq = <100000>;
+
 	status = "okay";
 
 	pmic@66 {
@@ -415,6 +423,7 @@ &i2c_1 {
 	samsung,i2c-sda-delay = <100>;
 	samsung,i2c-slave-addr = <0x10>;
 	samsung,i2c-max-bus-freq = <400000>;
+
 	status = "okay";
 
 	fuelgauge@36 {
@@ -447,12 +456,14 @@ &mshc_0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&sd0_cmd &sd0_bus1 &sd0_bus4 &sd0_bus8>;
 	bus-width = <8>;
+
 	status = "okay";
 };
 
 &serial_0 {
 	assigned-clocks = <&cmu CLK_SCLK_UART0>;
 	assigned-clock-rates = <100000000>;
+
 	status = "okay";
 };
 
@@ -462,12 +473,14 @@ &serial_1 {
 
 &tmu {
 	vtmu-supply = <&ldo7_reg>;
+
 	status = "okay";
 };
 
 &rtc {
 	clocks = <&cmu CLK_RTC>, <&s2mps14_osc S2MPS11_CLK_AP>;
 	clock-names = "rtc", "rtc_src";
+
 	status = "okay";
 };
 

-- 
2.43.0

