Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4149606A327
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 12:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aTKv28HZ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NiA0ei9q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bSmyD1gI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ED58440B06;
	Fri, 11 Dec 2026 12:28:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YJrLT5tMF3nc; Fri, 11 Dec 2026 12:28:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CCBE040512
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796992114;
	b=n/Eu7E8FcKnHiuBTXGnNv3fO7598jUDJ3FD+uV4xja1cblivElsSkJkzEdAFc3RVpQP6
	 NuHVT4U3g8gw4T/4t/9meyuKSv2X/zj0TPiIZ4xmtkdqPHI5Zlajcw17JLFCYZPfCMb+p
	 KEijU7h0Qaloot8U7DefLW5FMzSYuyjK7AhHfEZjL96/qEB8fEApoY50Z6PDqcUpjUkCM
	 AdyRZDUDbrtmTZ0Swc16CJ1o1jX5gNrpy4T+9zFaIxWxZ9pOuqUO1zNKnh29vyQVyXCN8
	 W1CD6PpUR3T/TevfNUZsKMahApyiJyDJQthUkoj+v+awVAfRp2WsXsLaHcK8QHjcsLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796992114;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Virus-Scanned:X-Virus-Status:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=f6P4veskXf2OwlFEy2TXQYxC4PPBLxtCOR2dxqL13mg=;
	b=tP1WIDFRh7AD29wkOfDBANEYR7Dxm5uy81TjH9KFpHBPur/kArf4rIaTEDONha8KBY5V
	 OfvEvZJOO0nscoPVl801G/A8BvYSoNj5F3D79boqElW+nkWkPZ0fexeQfdhvnRx+dyiYg
	 vmRVUaR64wTMbfrM/HOdTUBjoZeS9FzvWo93utMyU3RbfAiPiSYIaBE8XVdm4Njlc68B/
	 UZ73rfBf1reen0bDZF4fqm1mXVBeIGv0tJahp9hv2MmNSHCronWORfqiu+DPhDS/jrU6M
	 uH0LirAQaGUp+INOnabNOIg2gZchOWNsOdql1UAVbR9G65NvyFeQhGClQnHdGDHXvDQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=fail smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NiA0ei9q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bSmyD1gI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796992113;
	bh=f6P4veskXf2OwlFEy2TXQYxC4PPBLxtCOR2dxqL13mg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aTKv28HZjClOrnuxtlVST1pm0xDC8CCUxQLGIAuo+c8m16UKV4yVW7lX26KlBzyQ+
	 hVVsb1TaJmINmSuNFEVlKzsmQdBUcV59uDsXrsZlSGW+KoTo7+i5u/qall87IW6Nec
	 edOeeuXKf5Bq9N1CuQBBnSxzGdotHxinjusBGUkd+Pkw2SZQqVD03/rA2wwRRj54ei
	 yoq8913txB64B7Ze6lIDZ+f0/6G9S+7LigQiBhaE9qL5W51fZQCW2dgo/DUPCPXb1K
	 87mefM/+ak2fnQyoZygJqPbZ0VQLSXFsPLl8g8vDZjotjTnTp+9KdQsfjzAsjWs93A
	 cKteJM5G4+EHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CCBE040512;
	Fri, 11 Dec 2026 12:28:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 71E7E1BF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 12:28:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 63C4840512
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 12:28:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x9hsTnBL4DBQ for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 12:28:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A971D40508
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=balaji.selvanathan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 spf=fail smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=NiA0ei9q; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=bSmyD1gI
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A971D40508
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 12:28:29 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 35D88847DE; Fri, 11 Dec 2026 13:28:26 +0100 (CET)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 9298283108
 for <u-boot@lists.denx.de>; Fri, 11 Dec 2026 13:28:13 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: phobos.denx.de; spf=pass
 smtp.mailfrom=balaji.selvanathan@oss.qualcomm.com
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pdt62019862
 for <u-boot@lists.denx.de>; Fri, 11 Dec 2026 12:28:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 f6P4veskXf2OwlFEy2TXQYxC4PPBLxtCOR2dxqL13mg=; b=NiA0ei9qVDM+e180
 wgkSEGDsGbSwO5v43HsZ2+z0WyMPmVNEhe9Igd6VPbsHuH+z1guFmkx85TnS09vT
 O0vUNXFSl3lTgppWVoU8HTMu15owTgW08Pd1ZJyHdRjVRUDWedRwveMJUPmTVnVu
 0xwcm7BjEVs+SlqIhwa2VCm+bjdZIvL8pyell0AlyQ7hPKOa8qz3CbYPaU+VbZyu
 4mseXKfDPAzczlNVadFfPl0Rv7Bd+kKAeOFT/fTi/H1+TaIfph/dnffVZOUYm4fS
 hnjYL/LLacAtvsIg5bfy6MP9vMebd5YcHsHQYCE0HnGfbbrXm1Q8th0JqKuMcMIv
 6xG2fQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1u9nd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.denx.de>; Fri, 11 Dec 2026 12:28:11 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-383ec96a7deso1227862eec.1
 for <u-boot@lists.denx.de>; Fri, 11 Dec 2026 04:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796992090; x=1797596890; darn=lists.denx.de; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=f6P4veskXf2OwlFEy2TXQYxC4PPBLxtCOR2dxqL13mg=;
 b=bSmyD1gIIcbM1zd1qpA1iPC9GH9bev3Sdl5UEZSMLStfI2oebTh66rCAfc8zFkLjA4
 npZMfCQIvGPZgQtfdB0FWp5YyZddkSakiLBG9jBXCfnO/U8b50Ddu/wi5/wdJbxx7Sy0
 IGlDFF+E8SunfYofU7sNgwxTtG2qs2CNwDr5JYMNk3QMcyN11X/lOtsQ7RIiTMjAZiyg
 XkWUHNdaP0yWkitIWEYZOo3Nq5PEplwlBgKKxw4tVBN3nZ1ud9Urwa6ndPNV++Khw5HL
 Rfl/A04/reOHBHAPTmauZ6x9i4cnAaOR5eVevx/AVyiX5aE89+egjtbfd88vXdlKzlMD
 PjaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796992090; x=1797596890;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f6P4veskXf2OwlFEy2TXQYxC4PPBLxtCOR2dxqL13mg=;
 b=El+MBSiQE7/dgRlbTwiJe+Z/upSahXg/aUbXna5MPlG5fqybWWPcBw2ipD69sZrgzp
 +5cpQhZrZUZeL0U1GvP26evo7uMBKfWMg84C6AtaIGaNQOJgweQ7SN0Sdw2cbe8iMbDS
 dwwXkPLgjvuQDxdQ/AZAnga05RTJUAPCgiF+bPU310+1Bfu+miNGgx0fn2yQOSiemlJn
 3VzLyVKHOJ/oXViOFOCzMyrANaS0Fy6En5IlWxGiZbJFwNSQEJb09PpCqqwNAUuUAqOh
 9iIoUnduqFtRpjT+ktZZ/aZgB3veA6lFageg1Uc7R6Auct35jL8XYQhIGydc4ANwR4LB
 5g8A==
X-Gm-Message-State: APuU4Z/8B354A551Cj/p+IfN0gHghRyMv3uJuW82/wJYndJlMT4Mgezs
 vU6eu5YqMh9YRgAAPUN5svwgse5RmUuEhSaIxemY14QhZb76EY8ZkdqpaJLvmJ28jpS+melStEU
 W3/wD0NalwNXO64nuDKni1sPP8dFHS/HyEgVSHb+E7RHiRAAVEQac9TAn
X-Gm-Gg: AZFdTZdlMyciCJbJBAth1OTboOg8ArGOTb0FhV09gPqIOsf6AVwWcdNjMlYmzC2MOz3
 FGbLYGcsNJWcyhbtIjhsjVmXm/IMootxaO2VLLgNeaDL3hcFX9eeHvn3JadAM+WXUTETIc+CMB6
 yxwDLjkZCFx/63C+1/bNA60/MMeHystxR+XO+hkj2tBKPdbGqgq5EOmFCerwHDUwZgar6gVE0to
 My+kkaW6zWL5LMX3ehTrGPO12PwCq6BZ85uZW11l6SMRyjaAzsu9jSGUp+6UNQMkfjIHt1nY8M6
 rQy152ncyK4Z0tFU9bCU2nTVSdjxkK/C9t714n9IRS3mffQ9kNFrlwerdivXOZqf+5qvOk9FyJw
 dsYgW3BjY8/LN95tqdkhYS3XbaJBFs2dMnj7yhcvsFg+x2mNS6k2y7YzFWGVFe/H55TXxyl8c+O
 8PbSDBQuIu
X-Received: by 2002:a05:701a:c9e0:20b0:1b5:a8b5:34f with SMTP id
 a92af1059eb24-1b614dcc041mr2300826c88.15.1796992090106; 
 Fri, 11 Dec 2026 04:28:10 -0800 (PST)
X-Received: by 2002:a05:701a:c9e0:20b0:1b5:a8b5:34f with SMTP id
 a92af1059eb24-1b614dcc041mr2300798c88.15.1796992089442; 
 Fri, 11 Dec 2026 04:28:09 -0800 (PST)
Received: from [10.151.41.0] ([202.46.23.19]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b618941210sm6309102c88.2.2026.12.11.04.28.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 04:28:09 -0800 (PST)
Message-ID: <c09f13d6-4270-4ba4-be93-bfe25c9919cd@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:58:03 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] lib: sparse: Reject sparse images that are shorter than
 they claim
To: Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: u-boot@lists.denx.de, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>,
 Yao Zi <me@ziyao.cc>, Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Heiko Schocher <hs@nabladev.com>,
 Adrian Freihofer <adrian.freihofer@siemens.com>,
 Francois Berder <fberder@outlook.fr>
References: <20261124-sparse-bounds-check-v1-1-2382566b6a0b@oss.qualcomm.com>
 <179691051436.91736.16541842613479153811.b4-review@b4>
Content-Language: en-US
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <179691051436.91736.16541842613479153811.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0OSBTYWx0ZWRfX3G7HoZMDnUTd
 mT0k+cLzBAsf9QrHNeTSfTmBycbOAaZG+9eM7Dbf+obyU4g4bXbEOc5NpHYkgEjwJAL9kwG4auf
 JKRJ0uTJKlaQUV5486ulWA4SQRU3Y89oFkIYqIwExs/jalY/fbPNx8e0kqmFsW4iS9G22T2Bfy4
 2wYqOi/OewBITsY3SwhJuyCDI1PPRfztwTp+bsWpXrWz8RPZnR75KICay3+ZuJXkpJwnDFxvDhQ
 lOjh/eUXvMcIg69aWhOR7P3fy7i8CFyt+PweCuThohErcsx5CFRhnVBAaGzRkcibsMX3LfLbcRx
 jNVOqrwiRKZMytBRatTd28To39iwRQzRxPIcicuaY8fytTsFLJXoB0VLymaIcjdE08TdcEq3I4K
 o6Gq5mrvgGounbzlWJ0isB80QO1EYxgDsC4D/LpSeKTvBSZNunIdq6oOWWNB/aEAdizfOtXGqAD
 bQZdQM/o57cLplMAHZw==
X-Proofpoint-GUID: qdt4NPsqqndrNF5rbOKWsQg1d5HrsdMP
X-Proofpoint-ORIG-GUID: qdt4NPsqqndrNF5rbOKWsQg1d5HrsdMP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0OSBTYWx0ZWRfXwnv7o2G4ibnl
 Hacpu9+Fh8KuAM24AOrpAAdKDTyhJ3xXHkxYqGZQfTqsfo0MfuhLlAlAY4SqUUzWeiaAvyP/BWH
 wqRUoZW9+bMxffUzf6ySubsjS9OtsZY=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bec5b cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=07d9gI8wAAAA:8 a=EUspDBNiAAAA:8
 a=6ItQztV9W_mEtBVzUXYA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
 a=e2CUPOnPG4QKp8I52DXD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110049
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mattijs,

On 12/10/2026 7:18 PM, Mattijs Korpershoek wrote:
> Hi Balaji,
>
> Thank you for the patch.
>
>> write_sparse_image() walks the sparse header's total_chunks without
>> knowing how many bytes were actually downloaded. If the image data ends
>> early, it keeps reading chunk headers from whatever is left in the
>> download buffer and treats that stale data as a chunk, so the user only
>> sees a misleading "Unknown chunk type: 0x14" error. A stale RAW or FILL
>> header could also make it read and write data from past the end of the
>> download.
>>
>> This happens in practice: when host fastboot splits a raw image whose
>> size is not a multiple of the 4096 byte sparse block size, libsparse
>> cannot write the trailing "don't care" chunk. It reports
>> "write_sparse_skip_chunk: don't care size ... is not a multiple of the
>> block size" but still sends the sparse header with the original
>> total_chunks, so the stream is one chunk short.
>>
>> Pass the size of the downloaded data to write_sparse_image() and check
>> the sparse header, each chunk header and the data of RAW and FILL chunks
>> against it. A short image now fails with "sparse image truncated"
>> instead of reading past the end of the data.
> The commit message is quite verbose, but does not mention why we could
> not calculate the size in '=> mmc swrite'.
>
> Please rephrase it to be shorter and include a justification for mmc
> swrite.
Yes, will rephrase.
>
>> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>> ---
>>   cmd/mmc.c                       |  2 +-
>>   drivers/fastboot/fb_block.c     |  8 +++---
>>   drivers/fastboot/fb_mmc.c       |  3 ++-
>>   drivers/fastboot/fb_nand.c      |  2 +-
>>   drivers/fastboot/fb_spi_flash.c |  2 +-
>>   include/fb_block.h              |  4 ++-
>>   include/image-sparse.h          | 13 +++++++++-
>>   lib/image-sparse.c              | 57 ++++++++++++++++++++++++++++++++++++++---
>>   8 files changed, 78 insertions(+), 13 deletions(-)
>>
>> diff --git a/cmd/mmc.c b/cmd/mmc.c
>> index 81b1ca4ad846..8afccded47f5 100644
>> --- a/cmd/mmc.c
>> +++ b/cmd/mmc.c
>> @@ -434,7 +434,7 @@ static int do_mmc_sparse_write(struct cmd_tbl *cmdtp, int flag,
>>   	sparse.mssg = NULL;
>>   	sprintf(dest, "0x" LBAF, sparse.start * sparse.blksz);
>>   
>> -	if (write_sparse_image(&sparse, dest, addr, NULL))
>> +	if (write_sparse_image(&sparse, dest, addr, 0, NULL))
>>   		return CMD_RET_FAILURE;
>>   	else
> [...]
>
>> -int write_sparse_image(struct sparse_storage *info,
>> -		       const char *part_name, void *data, char *response)
>> +/**
>> + * sparse_overrun() - check whether a read would go past the downloaded data
>> + *
>> + * @data: current read position
>> + * @end: end of the downloaded data, or NULL if the size is unknown
>> + * @need: number of bytes about to be read from @data
>> + * Return: true if reading @need bytes at @data runs past @end
>> + */
>> +static bool sparse_overrun(const void *data, const void *end, u64 need)
>> +{
>> +	return end && (data > end || need > (u64)(end - data));
> Why do we have to do pointer arithmetic here? Can't we track the byte
> counts instead?
>
> I'd like to avoid doing pointer arithmetic here since that can cause
> undefined behaviour if data and end do not point to the same object.
>
> This can happen, since we call data += sizeof(chunk_header_t);
> It's totally possible that in that case, data no longer points to the
> downloaded data.
>
> See https://lwn.net/Articles/278137/
will change this.
>
>> +}
>> +
>> +int write_sparse_image(struct sparse_storage *info, const char *part_name,
>> +		       void *data, size_t data_sz, char *response)
>>   {
>> +	const void *end = data_sz ? data + data_sz : NULL;
> As mentioned previously, let's use the amount of bytes that have been
> written instead of doing pointer arithmetics
okay.
>
>>   	lbaint_t blk;
>>   	lbaint_t blkcnt;
>>   	lbaint_t blks;
>> @@ -127,6 +141,15 @@ int write_sparse_image(struct sparse_storage *info,
>>   
>>   	fill_buf_num_blks = CONFIG_IMAGE_SPARSE_FILLBUF_SIZE / info->blksz;
>>   
>> +	if (!info->mssg)
>> +		info->mssg = default_log;
>> +
>> +	if (data_sz && data_sz < sizeof(sparse_header_t)) {
>> +		printf("%s: Sparse image truncated\n", __func__);
>> +		info->mssg("sparse image truncated", response);
>> +		return -1;
>> +	}
>> +
> With this check this early, we no longer print the debug() section that
> shows all the entries of sparse_header.
>
> Why can't we call it after the debug section?

okay, will prepone debug prints.

Thanks,

Balaji

>
> Thanks,
> Mattijs
>
>>   	/* Read and skip over sparse image header */
>>   	sparse_header = (sparse_header_t *)data;
>>   
>> @@ -139,8 +162,11 @@ int write_sparse_image(struct sparse_storage *info,
>>   		data += (sparse_header->file_hdr_sz - sizeof(sparse_header_t));
>>   	}
>>   
> [...]
>
