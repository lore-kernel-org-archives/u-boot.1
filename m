Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF8A606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 02:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=W0971kN9;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OdbCEgst;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bhMzy0rl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2CABC80E98;
	Sun,  6 Dec 2026 02:26:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IjM_6P5EsbTN; Sun,  6 Dec 2026 02:26:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 47D5980F58
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796524015;
	b=sMHV9HlGedOHbPrQQOhmTsyx731Y9+Dnyt2t24uN2CxL5xmIC+UDRLM4Jhi7EuqzXfMs
	 OsisJw03GtEDJogMp4Y/3MjcsYgX/0IXjq6C6Ie0pD5kGL/0hoLrhG/nMQhD1HOJs61yp
	 Itg3wdEpq0VRoc6+3nHmaNyojq0Lvj/VvJ2ue2b1bF8l+sapvPogX6frtlvHr6UH9/Swy
	 9A+A7A8YhjqcW1UnmbJjT7XgCDWvaI0+dZnRym39+ezavUkUoJuQo+sqDE7O5TBpMB/SJ
	 jv8M8hsu1Yp+vLDQBM2IfFyaWMa9V24lp+2F/2MyMK1oTZn+hxBoeAf5AvkDMtm3H4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796524015;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=c92U1ywnp1fp3xqGO0+QsNbsMsvFDQlHPNg0kyZ6Tsg=;
	b=F4EtAk5S2wnvypJv0MbN/YOHPA/avVdY7j6UPtlJzmcM8ZHzj6crdNESf32H9Z03JME6
	 HAJXvH/V3BpdMsCqaocVNLJRLrH6ydi/Ff3rXJ4jZlAHYBQOJAF7bWGNLQIKulmLu6xya
	 pZh2kDvnAK9YVAPMb8U1spn/llVOCcN9fF4HzDm0zAy5P6k8fVRNzpNZEd3EyRivyaGpw
	 nz9ca3WhPwkq4gZwDSxF5HZL7ti8134/WyQu/VZN5v8RuG/bSzRqgEm2Z6kwLWxLnwiiT
	 XWc667ZM7KxWWkaQ6RNe27ol5zAdoMEynb29NFYvbxQ6+dKJ4DTrKJNgt7Ky2CjeyeA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OdbCEgst;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bhMzy0rl;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796524015;
	bh=c92U1ywnp1fp3xqGO0+QsNbsMsvFDQlHPNg0kyZ6Tsg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=W0971kN9WijZB+HN5SwhIEBMFmMrdhyfVE7L5BVjQrmClmt8AYcFTauqY3t0ZaQY/
	 +IWHBjhyGAdxnV5hxA1FiI8yXjJCJWg7ueJ+bsq/JSfbeRqco1X1EfXtRZ3QBzzfjl
	 qSPojDOoq2icHEueo1/m38AaVmRGno4NntN/XO79ykzTEuGT5QTsF39jM7x0BKwe7n
	 +E1kPQgWCLyb/l9QRLn8Jbf9ufw+Dys84M6PKFLeR1hEY9GktHbTjGt8HDuETBHpPo
	 dS7bFimQ6tfdqreUfHAjCLBmQSPyuej1h6cHRdCg/U5xsfacoXU0Rrfv/U6yvTcZfP
	 x1s6l7fPalIrg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 47D5980F58;
	Sun,  6 Dec 2026 02:26:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E1BFF33E
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 02:26:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DF15480F58
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 02:26:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L6cCly3WvKlB for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 02:26:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1ADA280E98
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=OdbCEgst; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=bhMzy0rl
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1ADA280E98
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 02:26:53 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B5NaRGP2596106
 for <u-boot@lists.u-boot-project.org>; Sun, 6 Dec 2026 02:26:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 c92U1ywnp1fp3xqGO0+QsNbsMsvFDQlHPNg0kyZ6Tsg=; b=OdbCEgstLmtqZxD7
 7iJOdO5/KW6w5ACnMX/DoBKgn1V5rT4/iEkgNwlNz2mP9gH9HJZO2DckGRVDxNdh
 /JYCTtjhuaskoOtHLEux3nlU+k+cOuDyxFeu3QJyaEUFofjGNtfxVoFArP1N+pEa
 Sd/VZZ+YZmgIf18NnDBqcyIfJ06Fp03IKVXED7vV/uEMAHNZEDNdBlrQ7BDa+61y
 ObV6w3C331TsI1lPtDqirn/avkL5SNZjpK/oVbVB/ip3B1kzSgHTlvpcjIaj3rNv
 xbToDf5Sc2l5686wcJMQRv7fWSRHSx0Wy2KWlZQ1MLy1HLFOWQ/IvshRgFYeWMnZ
 HyyB4Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs2njh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 02:26:52 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso3377914eec.1
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 18:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796524012; x=1797128812;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=c92U1ywnp1fp3xqGO0+QsNbsMsvFDQlHPNg0kyZ6Tsg=;
 b=bhMzy0rl8Q6+eN5F0no/NzMeP+a5PTJyC1r5Ik5zqZ08pi/hq3aY9oXryjb0NW3bNJ
 hMy4rmLOHX0RCTfutE4IEyoD7K+Hgg7bU4Mf1XG5jOpSy4wC0GwEDy27TDHd77YKMYmZ
 zNFzVHJmTFxCgSvy69Bv7o6SrjWQXmdesPczmqmtcXNBDm9QRQlkLm1kvKprSdnCPfL9
 Xo4BOKSdRiK8I4XG8B+SKmVjyHVI5sIoevG1z1k6kW5NEFtpl8UcKnsW7h/fiJAWKK+3
 i/xIWbVACiARer5oHzETJXb5yu9K0dzWmXVo546SrtxJ9oqDlCAkxyg/aA8WBlIa99Wj
 pS3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796524012; x=1797128812;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c92U1ywnp1fp3xqGO0+QsNbsMsvFDQlHPNg0kyZ6Tsg=;
 b=gd3TZXmMFGZw2aDRPMQCS2xGuy9BgZq7TTE/xTEUWOzPfFgguvMUE0BpbENSbslQly
 aRgSpRaYDBEJNOrbhtpJt0HweFu2mPlMSihyyRP478mZtCQPSDTDVVN2nPhaHTByVOal
 5DzQcKEEIsNB59cRHsQgBF5P+/EMozaMSBHtPFV88wbzNFE5FhgbiHjhHMFJDC7Qpcoh
 6IEklqvCPvTWVp+z72qzleMaF12BTJVUvfDL2EMmyCXjAPf18TonTOLPyg7WdSxCxNIk
 /jKcQDPRnczgNyIBZ/pKB8dbpmEU01rI6HPFeyObVQx8dCmM671jabDqdPsdFmmLyg5o
 jn0w==
X-Gm-Message-State: AB4q+uEMzOFn+ixRuSrZ4NugNAZ9OH1261R+GrJlQz6GS+wWVXq3MY/u
 MzlBV/5SapGTtH8v04GtnZ6eCKfO0VqonhW7wE2keBk/RwdNN8xa3iGWcMvhNHFldAbiEgNEwGe
 35eY9LD2zxl55Frt1DoPQfTj3pW1wS0tDGGjRyq3lYj0N6Yr+B22xw7unLvbhWaYN3qooyGA=
X-Gm-Gg: AZFdTZci/RB4/EyH6YYEg/7LDb2JkUYNUuAsWE57Ihr1rkxbIfxnOjQ1Odvhb7PpLBq
 5Q+zTqAXfhTe1DRB6E/7aLedjcJzOIobkigsKWGv3Duppz4ZcyFTWCvWnuL83Yq7RqiG8vFPoqK
 0DLOQj6hM/uzWFlb/9ptUhoCyuQ905DeU6yJNaggfQb7rtKqQEYQF6eg+l2SiyivdW9Mf1fYagH
 oErQ+2orqAutkdimG7Ys2gLjDmq4m9FeMPVM6OdR+hDySxC765c8hAWNRAtphJgNGk7b74H2K8A
 FHs5nBk7CCo1ajS6DiqSZuCUR34NprXeu5uR8l4RnERvHHrd8JnMpgRpxFfMoW0EvY9qGX6TmEk
 SnEKHOgldmnTNErcsqwkgj25TGA1WndajPCXhRKin/HVUjZpB32z3XsHuNvGBKpOL3zRflwpngP
 w8slbUrGc/U/rS
X-Received: by 2002:a05:7300:4351:b0:383:71a:2b14 with SMTP id
 5a478bee46e88-3875216184emr8470711eec.10.1796524011774; 
 Sat, 05 Dec 2026 18:26:51 -0800 (PST)
X-Received: by 2002:a05:7300:4351:b0:383:71a:2b14 with SMTP id
 5a478bee46e88-3875216184emr8470663eec.10.1796524011146; 
 Sat, 05 Dec 2026 18:26:51 -0800 (PST)
Received: from [192.168.29.107] ([49.37.193.185])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521bb368sm37427193eec.10.2026.12.05.18.26.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 05 Dec 2026 18:26:50 -0800 (PST)
Message-ID: <4e2974f7-968f-4049-858c-f42e5aa97105@oss.qualcomm.com>
Date: Sun, 6 Dec 2026 07:56:40 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/9] spl: ufs: add UFS boot support for Qualcomm
 Snapdragon in SPL
To: David Lechner <dlechner@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>,
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io,
 Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>,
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
 Sumit Garg <sumit.garg@oss.qualcomm.com>
References: <20261019-spl_ufs-v4-0-61432d0b258c@oss.qualcomm.com>
 <179625002633.3586051.4169591219116489201.b4-reply@b4>
 <b1756f55-9608-4e4b-863b-2042b67b9d56@oss.qualcomm.com>
 <d73ca703-4604-42a1-b9c4-b820b27ab318@baylibre.com>
Content-Language: en-US
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <d73ca703-4604-42a1-b9c4-b820b27ab318@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAwOSBTYWx0ZWRfX67VVj+htqbz9
 LJcDpxgXWzFudOCWd8tNnh0lW1N5yPHop/jWenJoMl7WCtJhVMRSj+FDftGBBoBL8JPMSVI0qJi
 TzWQhCrMsc2BDC9cIoG8moM5tJSW1jOMR3RAqewmOBpRt4yNAsEDzhfCwRnOb68kes3FKl6UDJc
 LoKBAuLEt317cHvEyqVvkIqezJl1NP9KgWdOWOSkdOcCzD66lLH45Rq507RIKnHHI37Yu0d2YYp
 4exO/y3bTB751LKNxZUv6MtbNPA9x8X8gp3jG1bpnccpMx2NfflEUmOcPF0WaYkDJ0Pgp8WVoCy
 kfhe5ZXzT1zi+Fsnpm1IMilNnlFSoiz4e8sHE6dOwJjB3JcDVexbLhbtgImehSYqBznt677rxiz
 6LzzeoIiMPbKwfqiE6f4MOL206nO8NGK3OBwvspiOYOzk6Jfct2DpWc4ftDhT+oyDWnMJr9W2pc
 G0WOgbNzfi3pMKGYYEQ==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b14c7ec cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=sOjuBiCVNkJtcKUikF57GA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=qVc3EjX4_nTDzqA1q4AA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAwOSBTYWx0ZWRfXzOlDDqIfC99f
 7eOuKOOwjGhoZnKjixFnt++hOE4Uv+9I5oTxqHTBPF2ndIuv0aCTnBS9LO1F3z54S09x2+QyWQL
 oiy6HVqAnFnmFDFa3Cn9qvMDckZvBW0=
X-Proofpoint-ORIG-GUID: mYz7UjCrhZPVs-VBobQvgPpaFUUhxzr1
X-Proofpoint-GUID: mYz7UjCrhZPVs-VBobQvgPpaFUUhxzr1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060009
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On 12/3/2026 7:26 PM, David Lechner wrote:
> On 12/2/26 10:06 PM, Balaji Selvanathan wrote:
>> Hi David,
>>
>> On 12/3/2026 3:50 AM, David Lechner wrote:
>>> On 2026-10-19 16:18 +0530, Balaji Selvanathan wrote:
>>>> On Lemans EVK, XBL hands over to U-Boot SPL, which loads the
>>>> TFA-OPTEE-U-Boot FIT image from a UFS partition. SPL_UFS
>>>> currently only works on the RK3576 boards, which load U-Boot from a
>>>> fixed sector.
>>>>
>>>> This series builds the UFS/SCSI core in SPL whenever SPL_UFS is set,
>>>> adds the Qualcomm UFS host controller and QMP PHY drivers for SPL, and
>>>> lets the SPL UFS loader find U-Boot by partition name or number.
>>>>
>>> Hi Balaji,
>>>
>>> Do you plan to resume work on this series soon? We would like to make use of
>>> the generic SPL UFS patches, and we can't get our work upstream without them.
>>>
>>> Just trying to figure out how to proceed so that we aren't blocked indefinitely.
>>> If you are not able to, perhaps we could make the requested changes and submit
>>> them for you (keeping you as author, of course)?
>> Was working on the review comments. Will complete them, verify and post v5 by 6th Dec 2026. Hope that is fine.
> OK great. Take your time and don't feel pressured to rush. We can wait. :-)

Thanks for the patience. Please find v5 here: 
https://lore.kernel.org/u-boot/20261205-spl_ufs-v5-0-307188d68995@oss.qualcomm.com/

Regards,

Balaji

>
>> Regards,
>>
>> Balaji
>>
