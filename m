Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99EAE606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=F03WPcuw;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFeFXFG/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JJvPE7k4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6E9E660BAB;
	Tue, 15 Dec 2026 13:19:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FsYxFw80JIX7; Tue, 15 Dec 2026 13:19:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6E8F360BC0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340770;
	b=O5tnjYdxmuYgNeTxkNuTc/EEJQC2RH2d0L3xQlUs4jwA6QUIJmuFA7W97prNgY05FgU7
	 Y5GcVFpLvJB4H9qZDVetVvVpyWC1I3Kn77o6Zn0JiPfyMACfGTGJ+4n1x6F9T4OcoGndh
	 6c24yLbdv9aQDp39+9ME2mcN7tRYo6xsD6qhrB4fcLP16hAh+8pEJ2otzzxyBfcLq9mmm
	 a3ZEnakXEZiUwQd7OFVSQtHKgii1FknbUmtr5ZWWLDflzLhrHmCA6cZhdT5m+SBneVtqA
	 buRvuOckIVOCU+phSXOAHq2w0enYCYCNTpAcoSZR2L6hbWWXB5opK14FGVvufKlwQ2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340770;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=BQVC91qKYBGUv+nDs939dRWM5UdIkoCfARd/xbeOGWY=;
	b=c5/AcDHV1o3rNSUlwP63F3OcqN0qdbbmT43H1I/B78m66I0T8jrdifVasY4ozx6JszFv
	 X/l/hO8t6nNEjeld8Ywq2r6xOYaO05Me6jk0iZsFdSNbCT15ANwvMogUJcuCpxhwtQ8XR
	 Ro1QRpdtzb9NMvLvWuyBOag780nJN3Tz6GnXH1+0+6bLIq7S1wf+vl1hy0UzO5o53iAYm
	 E5UwRFuQ2N2h3rVNHs8cxDSkWcPhUU+qgclXOZAL8Tim47kNGjlDaXDMNyKQQvtLxCyEC
	 VvEfzQ+PlXh+iEgMOmjJQpbX4iIi1gHybJYo5lfsmAKoonmXcyesoofOfPoUZnKZL6Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="GFeFXFG/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JJvPE7k4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340770;
	bh=BQVC91qKYBGUv+nDs939dRWM5UdIkoCfARd/xbeOGWY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F03WPcuwm6ewUKPGiPLYcrfSNT2hMMBH+5P2KZ7u0V3gKFPOFojKfsq7FYurqLHJJ
	 NJb2W5Yy+XVaYSZuFbkMu2NWeosq3UXRs1d1FHjRl+pQLXjF8II9ia0w+Dn8ih76Fy
	 xrTLOQbtflGNuhcHkh7ghGmviRnZyrHQJDKI5D8bX0gIKxpuaUCWPPwbSojcy9RYdN
	 psesz7XOJChgOpZzLinAHhXaUYRfGcbrKaz7MGgeaBSHnRN7am3haH+LPnJOKk8IyB
	 SV+Qj19Y+YtT96B1ZhPw9UEFUKnpXcO9HalgJg2fu2CseLFId6+WEzYGfZWgVX7IBl
	 V47Nz1MJEmK2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6E8F360BC0;
	Tue, 15 Dec 2026 13:19:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D30B111
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:29:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7D91E606D9
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:29:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rPkD1JUTjsPZ for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 06:29:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6ECD460656
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFeFXFG/; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=JJvPE7k4
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6ECD460656
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:29:53 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF4tmnE1465266
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:29:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 BQVC91qKYBGUv+nDs939dRWM5UdIkoCfARd/xbeOGWY=; b=GFeFXFG/ErSszvrb
 E+MjELkXD3hJD3cItLc2rBnmUlkjDRAvmFTQ9AZ4+ChNidcojYlxMAdRI0q/xByH
 RaRDREqsAH4V+6wo0wqfttXCej22yMzFvRjBZkHHLtSif+9MbSTKucvWsCcI4Z3E
 JgQkVrRIbvaSNTxs6Zg8svCQ/iUxoLhvhr+NJOUkY3hywSMDRXbNhifR/uhhVRBZ
 yb/1xxFW1sy6kX84tl8hkz6wl4DaEAbRb8fHZP2RrAqiCySLmOxkaSijKISf2SAa
 KIIGtcB8Dw6PCE+vaHqrKfNktYohviex+UQzlARzGmW/B6G/6NkCgwCYnaYOZkzZ
 7bXiqw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40a0c-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:29:53 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8dfc23cde93so383389b3a.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 22:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797316193; x=1797920993;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BQVC91qKYBGUv+nDs939dRWM5UdIkoCfARd/xbeOGWY=;
 b=JJvPE7k4oYZ+l0tC3m/EFCFTNu7zIafiWAumcfBlY38xK+pv0VrKAtNPHuldWqpLIK
 wx6jfb+dI0zZH8ltotjxqfkgxxBb17nZOHtXYLLlQZ7vKuOb4F7F7Kl+nZhKntTlRv22
 IvQ99r0tL4NsU29TQ1J32ZvTpxtaU+JqgiBUfB/PWdVdsRqQtdpPZQC+rIYw5HD07SVh
 nNXm9Tyexz1GFuzXCakICIkHvxA+aDbM43V0WGizsw+dJ/jB9u22wCgbhSfex+VdM4qX
 jijk3tTY075Tm/N2X34DFk4TwTaHKePpiJA9g9HBuWdwtYNp3y+aT6TrxSd3emLGH3uQ
 AUkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797316193; x=1797920993;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BQVC91qKYBGUv+nDs939dRWM5UdIkoCfARd/xbeOGWY=;
 b=snQLiFlgPKCVY1qRiSg6/GBNoMVIyX8IP6Ad6PyPYfSz9lWPeiFarpd2cfKt7ZEFxV
 MtChssj+l/P4UNJQLfHNm/ElrA741T9dBQZPeiFWNpDeHX5xDJaf32hvfYJFey5LP0vQ
 dxx3ZmrP5Tn1N6iopOikgmd/VEtctcj9Yv3hV0L0b684+YzUJF2BQw924t/d1AVAc+cP
 nUeRhNl8IUNtht1C1t1q/fhUqmK03/DL/7GAND5CJQ4ctLyWN4jhGSnofLN0AyNZFOiy
 y1KJezC+fawYLoDzQem36h9UoV8Q56+zHDSo0ql+jKpu9O/HvrHfzLSFOLJANTHYu0m/
 TckA==
X-Forwarded-Encrypted: i=1;
 AL+hErGYjt9Te3PaODHnj1cvQvesZ9rqXdGZH3epLobNu8+Eohx5D3f2OLqnii+dRO827D95ouoaHO0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGKPtZel05Y1TqDobZ6pzm2CWW0eGK3iqy5gGedOEjiFkatcNjj
 97cokGXR0VMmHdnvtZn2mG8cgx4Bkjs+ZecpflSgYgQxBYEpdsHBotN+XTJteRMhj2R6CNG5jLv
 4T3yBjPXx56o9ahjA4p0F+dNlj6ywVo09cEgB0JNEDxqGaHuVe6fMu0qYYWd86nS0m/H+H2c=
X-Gm-Gg: AZFdTZfI82CCizZz9w9Ks2NfBA4WpIkntko3Lwq0mX61o2sJw68ELgOtk/tbbh92eWX
 Nm+/eFCF82l6enzpFVXt/526U3II9/MlHtV6mIQqBCf+Ksj8BSAWnTc51tlBg3p8Ne9EMJQbkdZ
 om00zofLmVr8oKRQoA9PBe/VQuuRY5KzgbgVYJwkW1Mu0mJO8vGQ0T6lAQiX/H0bcghiteS/PHf
 BEWYU5tb6rSaQLmnwkh4rN+OJW0OwhMHZ5muxzpGU5o6JTZVlP3AoRC7yUVU29MNwS2rCdPCyD1
 QbeHbDSJCHQzHR9L97QlJIg9L0IH99V+HN5erf7iyNp+dWjun8fFA+wb19sjkHmD817KSCiTOAH
 MaK2q95QMn/Q+iLTnmbDV/hedUXx/fXna/cXO9IJIlXZfHZxNsmzGYCUC1redsKqKtEb9XFP/AK
 M5zgOWh/7A
X-Received: by 2002:a05:6a00:1814:b0:8e2:eb33:2654 with SMTP id
 d2e1a72fcca58-8e9ea9c4e5dmr6875902b3a.23.1797316192554; 
 Mon, 14 Dec 2026 22:29:52 -0800 (PST)
X-Received: by 2002:a05:6a00:1814:b0:8e2:eb33:2654 with SMTP id
 d2e1a72fcca58-8e9ea9c4e5dmr6875869b3a.23.1797316191996; 
 Mon, 14 Dec 2026 22:29:51 -0800 (PST)
Received: from [10.151.41.0] ([202.46.23.19]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef8876654asm775666b3a.36.2026.12.14.22.29.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 22:29:51 -0800 (PST)
Message-ID: <12489a14-ee5b-48f0-9a77-652f96a36a0d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:59:41 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/6] spl: ufs: add UFS boot support for Qualcomm
 Snapdragon in SPL
To: David Lechner <dlechner@baylibre.com>, u-boot@lists.u-boot-project.org,
 Simon Glass <sjg@chromium.org>, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Carlo Caione <ccaione@baylibre.com>, Anshul Dalal <anshuld@ti.com>,
 Petr Hodina <petr.hodina@protonmail.com>,
 Michael Srba <Michael.Srba@seznam.cz>, Jonas Karlman <jonas@kwiboo.se>,
 Quentin Schulz <u-boot@0leil.net>, Kever Yang <kever.yang@rock-chips.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Alexey Charkov <alchark@flipper.net>, Peng Fan <peng.fan@nxp.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Martin Herren <sputnik@on-the-web.ch>,
 Julien Masson <jmasson@baylibre.com>,
 =?UTF-8?Q?J=C3=B6rg_Sommer?= <joerg@jo-so.de>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Denis Mukhin <dmukhin@ford.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>
References: <20261205-spl_ufs-v5-0-307188d68995@oss.qualcomm.com>
 <8d27810c-c90e-4322-80f7-3d770c893758@baylibre.com>
Content-Language: en-US
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <8d27810c-c90e-4322-80f7-3d770c893758@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b20de61 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=bC-a23v3AAAA:8 a=IpJZQVW2AAAA:8 a=Mq-5ixB86bNbmdZs7McA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=FO4_E8m0qiDe52t0p3_H:22 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-ORIG-GUID: s41YxM6YWh14U6FxmOLfViYqiHERW36I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX+ofxtp6yrZRL
 fFZ8sxYk0LXyKDMOZyU427J9+zE/NRDHvhIV1EuVpCNy0Tq5Vudym9VLxgGi7hPNlR3Fvtch/CX
 pLpiE9OirP+1P56xI/AaWWgweHsp8QPwCyga4ghL9FqhqVVJCdShLuq+NoMRzl8ANsMhQ9o1wPL
 bPOnxsBSoxeGJ0Davn4FjVGw4ENIeM/qO+81OA7c46DXCabHiBuVTSlZSOGdR1p0FC8juoxvZki
 Km2FxHNywsyAa5rNVUP/Y0gS5FeRwzBA8H2uTy6StrJ7I1k+ONzfnlLnAdGXzEuwKhTsA3KeGPf
 tFHMKWBAUNv4SSs1OGnEzj/P+2EK0wpYfLOc5G1UO1IPO7cw5owjpw53ZtlUUlALNfx8Y2e77PE
 k7V1GjkSgqrIK6cEevjpzuY7Nkk/BiwEDTN2Rx/60lvWTzVlDS3UqUi11cZuDgA4JPj+a5HNbBx
 Xc0yqFi1rvh6phEUdNA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX+frSHfmZESEG
 ElsQLmEtRMgfR2Q9ZG5PktD7u/8QJttmZ4tp0ZUw5PcylPRIlNuhYFibzlgKBQqeZTpjNb0eM9H
 LLVtn62W5dHbBKMOqLalKJCZQ6VEZkI=
X-Proofpoint-GUID: s41YxM6YWh14U6FxmOLfViYqiHERW36I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150025
X-Mailman-Approved-At: Tue, 15 Dec 2026 13:19:13 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On 12/8/2026 3:41 AM, David Lechner wrote:
> On 12/5/26 5:30 AM, Balaji Selvanathan wrote:
>> On Lemans EVK, XBL hands over to U-Boot SPL, which loads the
>> TFA-OPTEE-U-Boot FIT image from a UFS partition. SPL_UFS_SUPPORT
>> currently only works on the RK3576 boards, which load U-Boot from a
>> fixed sector.
>>
>> This series renames SPL_UFS_SUPPORT to SPL_UFS, so the Makefiles can
>> use CONFIG_$(PHASE_)UFS, and updates the RK3576 defconfigs and
>> rk3576-u-boot.dtsi to match. It then builds the UFS/SCSI core in SPL
>> whenever SPL_UFS is set, adds the Qualcomm UFS host controller and QMP
>> PHY drivers for SPL, and lets the SPL UFS loader find U-Boot by
>> partition name or number.
>>
> For patches 1, 4, 5, 6:
>
> Tested-by: David Lechner <dlechner@baylibre.com>
>
> Tested partition number code path on MediaTek Genio 720 EVK with:
>
> CONFIG_SCSI=y
> CONFIG_UFS=y
> CONFIG_UFS_MEDIATEK=y
> CONFIG_SPL_LOAD_BLOCK=y
> CONFIG_SPL_UFS=y
> CONFIG_SPL_UFS_RAW_U_BOOT_DEVNUM=2
> # CONFIG_SPL_UFS_RAW_U_BOOT_USE_SECTOR is not set
> CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION=y
> CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME=""
> CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM=1
> CONFIG_SPL_PARTITIONS=y
> CONFIG_SPL_PARTITION_GET_INFO=y
> CONFIG_SPL_EFI_PARTITION=y
>
> And and patches from [1].
>
> [1] https://patch.msgid.link/20261120-mtk-genio-720-spl-ufs-v2-0-3ef93cb27dcc@baylibre.com

Thanks for testing the patches, Since I posted v6, pls feel free to test 
with it also.

Regards,

Balaji

