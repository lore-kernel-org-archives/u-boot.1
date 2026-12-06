Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFC3606A321
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 02:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wj3CvHR1;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpnqJlLd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LIU8SHg2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DA7854072C;
	Sun,  6 Dec 2026 02:20:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0ow-IZHuGRV6; Sun,  6 Dec 2026 02:20:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CE6E540723
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796523615;
	b=oR+CLg9j4ha8e4cg3tBZK3iuASh/z4E2XK9gLrb2QYCJ5kOtXd4mmB0AC+oeNZHlcGbh
	 0l563OO3OOBn9Y+h+g7ER7vx9iYlvnNbb1yRo4d5ZxNy9SbK4cctbKK8/rVFw2CSu3ERP
	 EEBzRoQ9mdNJEg1exycTQScra61nSj+v1e1oUiI6PXX8xyb6QFffMzXD1uu1752busXAm
	 nyipmksBAG9Hcn1p65WtfjyZ73CdOnL0AlOPWjTxJ7CRFbdWsMT2RvfHQEdrQvTJ9xkez
	 TGN2Jt/pFbVZfrsKT795CjBNXRfigvNJ8E+6XNbKIrA4D7L8z04PQfFe/jsTcQ4RAsQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796523615;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=M1amsEZXQOtnMJ1/2U5q1PB9onW6DO1vMVCjmpuO5qs=;
	b=U2+5QFLdD/tLY8QPj71pI5iHKEfGHMzP8sxZfjvQ3aittWHuiagigtd8O7VkE2Rso8CU
	 Pol2e+zBa4UV/M3FeX3dpTsLSeMIYn4CD/4+KadvGPoIbrifKZwhnzyP7YyDH2i+nph+7
	 42rRvyY5spMjQMEcb6Wi1DhO68PzAyg9inISCDlpSBNBoLixb50wa4P1I7IfbrWLKexdc
	 HpXwDLV3CRPK+xVgj4etOS2EtzIPNWp3ebkzZOov/DkqGbN8479Jin6MkQ4AHl4gLTbiz
	 kB/qOb5PVbh1pz56SP33jcptDx8Jmk2TuTMdZEXpo0otYeibrO3dLGaJSH81YP66z6A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpnqJlLd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LIU8SHg2;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796523615;
	bh=M1amsEZXQOtnMJ1/2U5q1PB9onW6DO1vMVCjmpuO5qs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wj3CvHR183jOmzJTdTBAve86RUUB2UU2sQNRcP/UXT62QesuY0TOkZIoGj6RB/rPa
	 WUgjdrRg21DDExVe9GtLiaC7A8Pv89QnTBEIImiEpocmWIJ8Tw6M4nkJSfgwCrUT5E
	 skkRoEcqMDCmgKUFmUg3jDh6+b0BEiCQUpTP4PVQzlSnYEm8AkErq+hOXYgcJSHtcP
	 Uoqsb1NIBl5kpc0mA31N/+9hMGWzebqMxznlcqmResHxSGTMkHRa9akyGgXjNNN21C
	 tzZkfQwWKdb9P9L+RG4iEZjMhJaQmirSE48c1CowADxYxcTM9rwvyLOgs9bWxaKCrw
	 +rIoVyqdxVn8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CE6E540723;
	Sun,  6 Dec 2026 02:20:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5178495F
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 02:20:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 37F3940723
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 02:20:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6IczwjgPdlZD for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 02:20:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AFA1F40721
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=ZpnqJlLd; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=LIU8SHg2
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AFA1F40721
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 02:20:09 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B5Na4GX2212700
 for <u-boot@lists.u-boot-project.org>; Sun, 6 Dec 2026 02:20:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 M1amsEZXQOtnMJ1/2U5q1PB9onW6DO1vMVCjmpuO5qs=; b=ZpnqJlLdAWNhC6Cn
 NIB2Df3EY16QpX+VA/qCj2X6URHitqcYkHo4OH+Ti8A98eL304nEKS45jVoiWzgp
 /5+LuyF3CJUDFxo+eA1JVECdqmzP2rRHqPFDThJm1F7nuZccHud8NPZl2ULMaci8
 CzPBrzqdE+eEHfnNqHW/WgAO5/74K2SiZfhENbfvh3tPixNRzjGZuX2muaa2Kiue
 f0jM2fkW4ddXieG4pSyLLF0sTg5I7xgYuLnyS6hKkrarMJntot1exYn4Lzj/2NIm
 9U0QZcW4Th8hMh9Z0cMSoThZJGIpX7L8jessMi7mstzG2r2uVQnPTgXu46Z7NYOY
 KWUa7g==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8am72-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 02:20:09 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b5d5ebd4f4so4656511c88.0
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 18:20:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796523608; x=1797128408;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=M1amsEZXQOtnMJ1/2U5q1PB9onW6DO1vMVCjmpuO5qs=;
 b=LIU8SHg2Y/dc+AJCbCobPitHJty+KDA9iHU9XMG0eCo0H/IS06Z+WiLyc8k9QUFMbc
 ++MdBFmXXWHpGMrB7PPjQNG7GHg642qw24ZaF7t0EBoDkURiYN7mbF5zG/hQ7DKPeTec
 lVMznCWz6z4EZ9Q/UWxZHUh4L5xsHfcRhqb0z9qgrsZEuU546FPfv91CzkYh2Wpxqy3e
 LkDSwqQEeXcjKyGKtsfReu0vCXGZjYBfz6r1mstB+SJrKKxf+6E3mA99tWtk+5269Zqb
 l9wDoS9kC2lnNNJQ0SGaF65c8G2tKrGpCnvxZJ8NTJKDXt0kPoT7FRbgDtmD3CLfOdfP
 VwLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796523608; x=1797128408;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M1amsEZXQOtnMJ1/2U5q1PB9onW6DO1vMVCjmpuO5qs=;
 b=dGoFVksdSFuiWzymDCpwmbZmwgEOgiGPm4AWv9skKEyp/S3+iHIYXM3zrf5tYRyuH3
 C0pY5zmPIG/hpqIgCv7KqaFz2wO7HbysxBGkf3GvXsl8FRap7Ae5iuboSk9gSg8zqdSM
 0ryA0Ms6d3tprE/Z+4LOhhP01knkiy0GgUVJFxHBw8k7ByGYuWOHmqtCLujjX2OsNnrq
 g8J2MW2rQChzFa9sFYFCHCFu665qd4YrZ9jnVmVGMMdRnLWtib8Grpyl3XC4Jkli+3Dh
 oZTgc+x9Eumrz3uEhgojuYOBMDy9vT0QnPbvHjVK2yziuEo0vBcoGCGKOfW4tFRI7axz
 t0PQ==
X-Gm-Message-State: APuU4Z+1JH+rPUqp4KGH+BVWf5CWV6g2Alngyhq3BTNgbPmvO8m2jVgt
 N8QruHtDUqgw7KrLJ0kX9sRbsEDWSHTgPgBFm7mqOT2CLbByeKGVdXa/tqpQ+KyaYGScDO+yRq+
 bAVqPnMbndi1PUObWMtT0t/o4LYtNyJzxFdXO71+kKm4Je1QkvnHucoSaWVkxKjGvPKGPgpk=
X-Gm-Gg: AZFdTZf4xdKozctLGu7Me1lbusZhFkSWpzWM1cbz7rR3tH/7P96SK4wEBXSybxcXAs5
 uhdg+xmVcfCwkeM0IynjvQEdKH7hhsr/4+J3/eeWXbIf4U05X0AJG32XzI5kJFi4k09nqTQrOgl
 ABIooVrCaHgDSVoT6aA2djVrNcmURYK87M6jH4MVvZU23US1pOLDRVb4KsS51n1YCawh0hYEcv2
 GcxTCwFv4aEV9WHj7+4n6mTlzXTFdab64zFXYKRq/5en51dEI/vewOm137DkQN4xpzj/QPG/lm6
 9tNO3YJS6ptojpP8iWYFxc4uIuV03tbNu2T0SMk3MVQxKNeV2a5QigYovzQ5Vc8IlOXvEVle6uX
 6Ip3YQ76RZq6/oBuRfrjwjJzoRdQVo86M9lWls9wuR62gopfrJIWM2tV5iLXLa3jyphPIxIT7g2
 XuIzUtFmY0fHn5
X-Received: by 2002:a05:7023:e60:10b0:1a7:7160:ffc8 with SMTP id
 a92af1059eb24-1b5d70c474bmr6067493c88.10.1796523608274; 
 Sat, 05 Dec 2026 18:20:08 -0800 (PST)
X-Received: by 2002:a05:7023:e60:10b0:1a7:7160:ffc8 with SMTP id
 a92af1059eb24-1b5d70c474bmr6067470c88.10.1796523607757; 
 Sat, 05 Dec 2026 18:20:07 -0800 (PST)
Received: from [192.168.29.107] ([49.37.193.185])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6455949sm21572797c88.9.2026.12.05.18.19.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 05 Dec 2026 18:20:07 -0800 (PST)
Message-ID: <84403209-c215-4dc3-a40e-a72f6c8324e6@oss.qualcomm.com>
Date: Sun, 6 Dec 2026 07:49:56 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/9] lib: update charset.o build rule to use SPL_UFS
To: Alexey Charkov <alchark@flipper.net>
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
 David Lechner <dlechner@baylibre.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>, Peng Fan <peng.fan@nxp.com>,
 Daniel Golle <daniel@makrotopia.org>
References: <20261019-spl_ufs-v4-0-61432d0b258c@oss.qualcomm.com>
 <20261019-spl_ufs-v4-2-61432d0b258c@oss.qualcomm.com>
 <CAKTNdwH5XLcCdyA-QuTVrPcZxSoeVYbjtXxEnmWcMTG-YMwwcA@mail.gmail.com>
Content-Language: en-US
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <CAKTNdwH5XLcCdyA-QuTVrPcZxSoeVYbjtXxEnmWcMTG-YMwwcA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAwOCBTYWx0ZWRfX9UdclFSsLoFv
 1xFxKujR2/90Dpoit5jod362cLC9YkcbnxoRxHrj6DuvY7OkG9tlpqY+708tLGfRjbqR9D5p7Va
 gGQhL6dDKcP3kE5msJpx3NLfnY3ljRs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAwOCBTYWx0ZWRfXxxiAqhkbtKNF
 F4y4paRGPqbPmXRL8odeLsr/bJteafhCnYXDENBMUK4c03/XqdHLTH+9nhEiGUrizuqzgfkH/RP
 wm2zYeoSiYQwQll7qyCyreL8oySAGJTEO2azjAvPg90jC2WxM30J1jAmXjMVG0vgB95Cg3FsRdm
 alBLpZ0V15kxTqAQqDd2dVkE7CnnAMDmZBhM9xZvfP2W9+qVmlN3NVO7FzxZzyyR2uJuhChI+oj
 /3TeCouMZtiIbjoQPGIH4oGb1drf129qac8u8aAIuFDI09ATq3FH+h9RtStzP7t6yxGwh16I+st
 Hfpli/V0ilwkKY4xBeqMj1SAAiaSIZHvhNC43rz2b4elRn4Jv4Wdaxau+wTpfOZBj04SJFm6n5V
 oyjXlBsYwKNTvA7bsrzIliRFpsTggLzMdflfE1hT5DF6ZyX+NLqIsHtQ5b2sEzcdd95kvAS59TG
 mpUF3bZC6NZUC0p4EvA==
X-Proofpoint-GUID: gDFkOWbnnTkehjf01mLU3EH-dXQxiIxH
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b14c659 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=sOjuBiCVNkJtcKUikF57GA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=k-42gJp3AAAA:8 a=v_fJizZMgjaZX1LuRVwA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=vBUdepa8ALXHeOFLBtFW:22
 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-ORIG-GUID: gDFkOWbnnTkehjf01mLU3EH-dXQxiIxH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060008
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexey,

On 10/19/2026 4:28 PM, Alexey Charkov wrote:
> Hi Balaji,
>
> On Mon, Oct 19, 2026 at 2:50 PM Balaji Selvanathan
> <balaji.selvanathan@oss.qualcomm.com> wrote:
>> Update lib/Makefile to reference CONFIG_$(PHASE_)UFS instead of
>> CONFIG_$(PHASE_)UFS_SUPPORT for the charset.o build rule, following
>> the rename of SPL_UFS_SUPPORT to SPL_UFS.
>>
>> Reviewed-by: Tom Rini <trini@konsulko.com>
>> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>> ---
>> Changes in v4:
>> - No code changes, order of this commit is changed
>>
>> Changes in v3:
>> - No changes in v3
>> ---
>>   lib/Makefile | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/lib/Makefile b/lib/Makefile
>> index 30092dd4a04..0901804323a 100644
>> --- a/lib/Makefile
>> +++ b/lib/Makefile
>> @@ -150,7 +150,7 @@ else
>>   obj-$(CONFIG_$(PHASE_)SPRINTF) += vsprintf.o
>>   endif
>>   obj-$(CONFIG_$(PHASE_)STRTO) += strto.o
>> -obj-$(CONFIG_$(PHASE_)UFS_SUPPORT) += charset.o
>> +obj-$(CONFIG_$(PHASE_)UFS) += charset.o
> This will probably break bisection - is there any downside to
> squashing this patch with the one that drops the *UFS_SUPPORT symbol?
> Existing board defconfigs will also change behavior across your three
> patches until all are applied, which is probably a bisection problem,
> too.
>
> Alternatively you'd probably need to do it in two passes: e.g. first
> add a new phase-aware UFS symbol, make UFS_SUPPORT default on it,
> switch over the defconfigs, then drop UFS_SUPPORT (or something along
> those lines).

Thanks for the feedback. Right, this will break bisection. Instead of 
doing in phases, have squashed the first 3 patches into one so we switch 
from UFS_SUPPORT to UFS in one go.

Please find v5 here: 
https://lore.kernel.org/u-boot/20261205-spl_ufs-v5-0-307188d68995@oss.qualcomm.com/

Regards,

Balaji

>
> Best regards,
> Alexey
