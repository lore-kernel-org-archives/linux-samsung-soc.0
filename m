Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632709;
	b=jJKVrgIzD45jRJpHurctRPy/MXZfLhEQhmD9IJw1amROaXXfgMxY+jyYBrAZdKUM9WA3
	 rbIR4lha1siPv53kLf+0/V67tG1kBpBWkfZl2yTYB4tlsSpDdNW2GEWWJRKfjljoVpclP
	 OjDzqfq5wD3tzeog1ZL7pujX44JIr6pHMvtlaH0q/QYdY3Xet7UK+N9iNY9E09525kT2n
	 2dBzoScmwdAtgVrZHwMuFWdPapiMWdZfjW0n3Z59T9+UVF9mDmliMQjx2nb+XsAaMypfp
	 XvubAWQgYMnomGM/0ZWSLfqS3jfdEU2qm+TqWZtEr6fQ5q6RD5qllpf1IQVI5xvivGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632709;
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
	bh=eMHFusH5sDhTdVJ3LGpd+CxgXhaPie9ChUckqnzNtKU=;
	b=Z4rXS7Wsa4/fYzpXCW55va86AguvZWggJOaxUbp0je0g9r7upiSZrhflxl+Me10V/o1y
	 1Gqhj9z2QOih6GLScDUkZB2nRVI8Zppncks/igO0gjIlDLW3vIJtVYHGP3534/Mh0bZtL
	 zB67Yybfntw2A31jCNY5AP5kX7JOG38x/vy+CNzz/xyj6inD/WDtuqKgXy9orFpKjw3Hg
	 Iui+NVj8XzE0op6qvWpKPC46I9KVMaPyVnY7mvt8xCv9x0x4//QW8ft4SrS7oHb24vptH
	 zN8q4QUEnU3Gfb6upI7SINyDo8e4UBS7YzJYryNAUIHcL+q5KXZgYPypO4FRAReEMTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=HldRk7I2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.53
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012053.outbound.protection.outlook.com [52.101.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE0E606A68B;
	Mon,  7 Dec 2026 08:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE0E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=HldRk7I2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dtLs5f52CUkV3D4krs4bWtXX0e2PTgAhKKsHSCG4/j6t6b0cWq9yO2CteovSZ4+MCkkbJnmolc+t04ljZpqYJxg8HL/3KGMdxar2n/l4PE9oBZHv5odaNQFou1R9vUfj4osB8CsqhwQN2E7bqzDpgpgJcUbNhX/IxPt/VLUD7xXVB4ZNcBUBbKg+wyLTL6lPv3nKlcqJwogRoaeHf5QweNzDtgOEqnzivxz6dhjLtJOeYeQZOzCg1orVejr/Gr4dV3UAkaNJJJ4Dsy75xNnLtOEBKTN3poN/6i+buZO8xHvDPlKychEyr+uiXkw4Eyyvn7ia2a1+hpoEp4WI5qrprA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eMHFusH5sDhTdVJ3LGpd+CxgXhaPie9ChUckqnzNtKU=;
 b=M4VcIIRs5t5p5e9Py8rTc3Nx8kfdKC14+Avbu015TIB47tnlJ3ek93T+f2+RBX4KXB9Ldl7W+IZV/CuBNFEDv9K1CnlJPK+4ttl1k0oTVJ0rAfIFMmonOLLJt7XLjo1E5QPy6rbDYeYJMPTfJIrRV6OXfdt/pBQt8OMveBjc3FprmgbQkqTqreUmEO8KDU/acyU0tzXzwauRs0WrouIKhpm54Ubp2mWdWwlIkgwEZzTeJjIN/WJ6CORMX6cnKRLhyWSHeSz+E6Iw1ojnOMM42IXiVkUt53xQKT0kvLXzFtLl0f7ZHnct7t0XusSGelgIC6q9rjKH9AV7pEjZgZUUOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eMHFusH5sDhTdVJ3LGpd+CxgXhaPie9ChUckqnzNtKU=;
 b=HldRk7I2uzkeieqMpeU2RQ3J32p6lrTp8TvMOlDMBc44RTu/f0wbGZ2eSpjQhoq9TLxkV2JVw7h+iAx9+xiHMDx/BoedvX/wNSk383biZ/rBrhPblxc5tRaI9Gp0eAJ6UwgRQWcQYXySy7mY32Wn4OB0Vvmas3/RKBYA6Wb0Sq0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by GVUPR02MB11855.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 08:38:25 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:38:24 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:29 +0100
Subject: [PATCH 16/22] ARM: dts: samsung: exynos3250-artik5-eval: align
 multiline property
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-16-d703c6e16ec3@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=972; i=henrik@grimler.se;
 h=from:subject:message-id; bh=mx05a6F8pmuosF4BuB7qUN4Irk6SKv3zEYsoQ8RVjT4=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrFnBA1iKclrwC5nofypZUkjFs+GxChGBJGon9A
 lRHd7ggnNyJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxZwQAAKCRCwB25JC3Fh
 a5FoB/4g/GfyEMCJuULc8/5SwZYZP7fATK2T6Qp/acWF8ykOD0ttSIkjz7OkcIfmmCXIn9uANul
 YyigzOVNmn3kHMtTeBlk7+yJPmfSxg9BPnjy4EHJlN4spwMEVcMTgZ8/7jpYrFywBID9OeGBjMH
 djT5LLYPMj/bo3wSCt/NNScfwL5Kzkap8E27o70PCj6rNbMTuVLZU7zbBq3wR43/HlonyntjG7w
 WCx6oKi7L34Gx21VkshaJrqQXPikNRsn7IiN9rtHreT1Xl+j30VDZugvRQhZlrO54nugm3j3g2T
 XLbTpvtsyvQf9NUnImbPh/Ea0kwPtu6hx13KtV/H+RjOd2xi
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: GV2PEPF0004816C.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::493) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|GVUPR02MB11855:EE_
X-MS-PublicTrafficType: Email
client-request-id: aafa891f-c8db-41d3-8f5a-108e8b587e8f
request-id: 356bae5d-b8b0-4736-e2be-08df543d753f
X-MS-Office365-Filtering-Correlation-Id: 356bae5d-b8b0-4736-e2be-08df543d753f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	ckdzXQJQIQfBV4Ve1ZWUoxDQiqzsf2y5goZYtx8FuJfA7Lr9nhorFOII6y/5fZ5Joeuhw5yFconCsiCEZkxdh7tVoUBhvSM74wW0cPySMoOoEi1+J1dk48zm11agy9YA1H7sZ/gLtoSCr28i1sGY5Z9ZONVbnIWgWkl5PV30P/u3nQIrD55okPnkZB1JJzCg0tmB80MVmGZ9tludGakfF6VAbn255FXYdukDY+BQdFlCJaYnevXt1/H2FwPCg8uLcacifgn9SW2wLhB0DqKqxsKhulI84WLAHoO7cWkYknGezjGUOJUCwoD/dRQV6p05EjBdonUTCuiV5ZINy7pm3rR/xlBF5aAbVliJ5Nkkwnd4Ju0DCXdSpYhOxBVtX1+WyY1P5RxGKd9Jao5Nq/ffkEhpUVF3jYm83seZgQIJfev5uOiPYDZT2F2lu2nLUdLqv16Jo8Y91ry+T3hZu4neyZKt1N0ITjT0qfAbmvj5XI94NlCnuuTB9r7vPMtSvFOGhjzFQQXc2lMs+2yiVOrQmkFIDWi3e3qD9j6YAtyXAXuE/YAqv3tk9BVZtcJyii9ZY/9yhQFWmv2T0HLPYr3F0fkbik5p9uVt8B8WMZ1bKP3z0xmv+8w4KAqmkReMuytCsf1gDIIVtsWp7xHnqb9E9PBtwBZrAzXUrPg/vSw1KKg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?LzFkcFo2TFlFaFZ2ejR2K0RPWVNhWEl0bjM2NFMzTDhXWnZreDJjQlJPN1Vv?=
 =?utf-8?B?bUY1UHk5WWxTYWsyU1B4RGpLS08xZ09pTkJEUzMxRS9uVTRqcWg4ZzZSZk92?=
 =?utf-8?B?eGhKT2trNUNGbFpyZUVKRHpDL284MlQ1dnkzL0dIUGZYRTkzN0RjSVNEYTJQ?=
 =?utf-8?B?YlMrSlB6d0dLT0l1MllkWmhQZ3IvaG0wYUVDTXpjUnN0Z1A3alZnN29zYWFl?=
 =?utf-8?B?bGFSaXZja0cxK2FUNHNXT1NDVmYxZGZIOHZROWkyeW9CeElucS9RTHBqQjEv?=
 =?utf-8?B?U2Fsbkd5dWQvdEZtcElZSlJJZy9Pems4V1dxdXpaVmZUaFRmVzdlRXE1aGVt?=
 =?utf-8?B?OXMyNGxQNEdMOWJXWE5tWVdMRFByWHJDK3p4N2g3VUNMQzZySi8rWFR4bXNs?=
 =?utf-8?B?WHJTTE1acy9teW9SenVIeTFhd1pXSTVvVFFXK0xMY1dFVlpUVGUzZlo2SFpV?=
 =?utf-8?B?YkdHcVBFMEcwU0orTkQvYXdnVUxhcVg1MlFzSkdZVUhBTGI5YWMxNmpzU1Fp?=
 =?utf-8?B?UHllVWI3RUNLMzhpSUhpQ3d4WldBdUw2K3lqMThDZU9QZUNOUkNBa3BQS2hW?=
 =?utf-8?B?MmJpejVDdjBObkpmekIwODVwZnR0ZlpiWGdIZUtsUDFQa1RMU2FTOFZCL0R4?=
 =?utf-8?B?R1pTQ0NQUmQrYkJUSjZ3M0J0T2IxRjMrcUFvTkxaWVRlbG9XVGlQWFdya0Vy?=
 =?utf-8?B?cTExamg1aklxUGZqaHBxb2gycEhjUFZiMVVOMGFnV1AydTFIVVV5KzZzclFo?=
 =?utf-8?B?ajlNalVSQUs3MTF4WlRzakpnWThUYnQ3cU9KU3BZZFpTc0FoRk9iWnNvSFdW?=
 =?utf-8?B?VmhLcFBGSXRQSXVKVURYa2swQnVVUUZpK252dk9FY0Q4RTZqdlZxZTYyVzhP?=
 =?utf-8?B?S2tMUEMzMW1IWjZQZ3NvYk9ZQkw4U1RVQmM4Vm5ib3JmamJ2MlNMQ3RWaHRE?=
 =?utf-8?B?K01SZkkzMEswZDZiRXg2ZTRNZU1SRWdCa0dUUDlhdnE0UU5TaXlNd2VkQ2c2?=
 =?utf-8?B?VGtlQzc5OFBrN3VyUkxzSE0veHpMNE8wa3NqK1pBR2VQekVwNFl0WUgzVnF6?=
 =?utf-8?B?YXhQNGxpck9UVk5VUms4NFNMV1N4YWFPY0F5VWR2RzI4MzhveVMxdzdtb1dp?=
 =?utf-8?B?akI3RHpRdzlwbVJlQlNLYTRZODhhdFFsQ0NDOENpY3lwSDZUSFVnR0VsR01v?=
 =?utf-8?B?NllLK2JCU3YyYlp3dmpyYlhwMFhUV0xWdnNuUmQrQmJIbFRSSDE0Ky9ZNEx5?=
 =?utf-8?B?cVpBVXhDUkowMFIrMEx1ZkE2SEt0S0tZY3lReGR3UlFrMUxrS2ZkRHU2eUFD?=
 =?utf-8?B?Wk5CRkV2WjJGYTBpa1Iwd3N0bDk4M01KTmRwYlJxdzI4L0xUallaYnptUlRL?=
 =?utf-8?B?UXR3cEJKWGt5T21RTDJCQXU1cjJ5SHVGdjBWWk54UEJoWTNXb0J1Q3VoUTdF?=
 =?utf-8?B?SjFINGIrYzY3RGNkRW1XMDlINVJmVzA2aTc5dThyR25vb0FibjlZL0ZHSmxr?=
 =?utf-8?B?QmVsdm5oYlJmNGkxN1h5VkRRZUx2d3pBMkJqYWRkOVJWcnpuVVFpZVA5M3JO?=
 =?utf-8?B?QjI2UEZJWEZpNkFWQWtKOWZhVGVpcTBxQXozaDFweDNjek9XSWdFVnRlQU0v?=
 =?utf-8?B?c0xxR3hnSDBuNitoMTR2TFp1VENXYzU2aWVJYkZUNjhyL25Ic3ArRUR5d2ZN?=
 =?utf-8?B?bmNVdUpQdTFTNDlOSml1d2dzNEVsdzlwTnc3TURqd3RURGJjRVU1d1pvaW85?=
 =?utf-8?B?TTU4eHE2WFIrcXlsYTdmMUhhdFJJY1hLQkhvZURmQkxnOWI5c1NxWjZLVGVR?=
 =?utf-8?B?ZjZVZ2NiUXEvMXkyclpuOG9kN2lCUWxOQkZxcFY5Sk5xd0s5RGxrd2xzbTNU?=
 =?utf-8?B?Mjl4RzRrVjZWN2JuOEw3Q0NrV2tCVUEvRk91MGFtZk9JTndTVmNYWTVrMEwv?=
 =?utf-8?B?SE41WUo2c2pKN2tYQkMrUE9pT0I4Q20rblNNTlc2REZYbE1zZ1NxV2VhbmRj?=
 =?utf-8?B?c2c5YlMzTGFyWjN4N1BnOUwzZzVBYS9hU0ZRbXlpb2xIVC95b3BBQkZRbzFO?=
 =?utf-8?B?MXhQc0ZKSllyY0VTNEpzajJMd2Jvb0xERldYT3NHT3h4OXFJWHQ3dFNucFJx?=
 =?utf-8?B?SUVBWldsQzMrWVJKMmJ5UTNrQmZDUkFFYlg2SHA5TnJ6THFtWVlndEpmMlBt?=
 =?utf-8?B?S3RDT1NTWDlJOEpwL2pBQUdNR0p2TDVRaFRyU0FTQTJobHJjVDUyaUMxUlJG?=
 =?utf-8?B?ZDlCMzJMQ01GcFd3c2RFeTVQZUFERGVSS3U5OSs3Q0R6cTI5cDhOeGI1cjZ5?=
 =?utf-8?B?aytDbmNlRzV5Yis1V1ZuTlZXL0w4NVRTZTVDbGlNSHdNR0FoZUN6QT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 356bae5d-b8b0-4736-e2be-08df543d753f
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:38:24.9339
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: em4SPMouf25tHu6ZBXg9EyO0h80y+H5cQ8OS16zQR6YL4Y3hAYfhfmA8rPtMKDTeUTUn8HFLxKIpbcuaQau89Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVUPR02MB11855

Multiline properties should be aligned to the first " or <. Fixes
warnings from dt-check-style in strict mode like:

  samsung/exynos3250-artik5-eval.dts:18: [continuation-alignment] continuation should align to column 22 (to < or ")

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts b/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
index 660cc7fac4db..38a3ffd3d78a 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
@@ -15,7 +15,7 @@
 / {
 	model = "Samsung ARTIK5 evaluation board";
 	compatible = "samsung,artik5-eval", "samsung,artik5",
-			"samsung,exynos3250", "samsung,exynos3";
+		     "samsung,exynos3250", "samsung,exynos3";
 
 	aliases {
 		mmc0 = &mshc_2;

-- 
2.43.0

