Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D04E606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fNzfk/tg;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=og1D7vE8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jo/P2pg4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3E4A980FF3;
	Tue, 15 Dec 2026 13:19:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eCVfjHlmqwDL; Tue, 15 Dec 2026 13:19:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ADCA780F89
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340768;
	b=tSG2/+vN6+mjwuwNcxEzmYOZX1ccVKzfEJh1DC1/cwL4GT45w0NevT5b10/qiJHmbO1y
	 jtTSch9FOxXAZO2/qrqBwSMLnhIdKPDrf92dQH7vSm5+PVJK/8YSadgIVEDASLk2t/sXk
	 5WbqLAtTv4kdUGiBa4QL/TiaaEmkHEgvwu3pjKlnOWwC7rp98iKgaKR+ro1kT9LCj6ZDU
	 Pow1UoRIfX9dWatTkAr6Se8Bc04BADDdm0+r8QgPRpd3COH03ekdDKSq61/LeUF9oNTye
	 MjU/E3iPPIQN6XtjOMsMfz8g5izx0WouKdTiS0JFEMC0jvtXFd2jL6mpJH7nhJCkGpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340768;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=0VK85s5H28ULJ+1O3u8RVJqbjOsrZuY4awVYBgfLYgY=;
	b=YDab/SpdchWk8jukulLi+a+9355JyoC33r+VahqKi/mhsL3QlmsAQ+4hdtuc7AcRxXcV
	 W1jxnKvd12ny7fl89KN/Zg17W0+7s27kW6+kTeaYsHTjKp5TZFWF36Y8YvamDpWcjauVx
	 Flq5BvuU1GVKkvRS3OXPecSgTUK7Jx3KQsxZj8zfXIK2/kTyDEgic0t2gVdAP+EIVQRAx
	 xaBMVwFpiUQSoDh3DxnaFtZd9Br5Zg2T9bknjfDgokE4dQWvjH9MP/gW1v1Taxa8TBeQy
	 UFbqX378iQPqI08wuZlKOHAMt5c7HJ4X0fnDPtqlp8yEiSF5BqLuWsaKO1abtG62mtw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340768;
	bh=0VK85s5H28ULJ+1O3u8RVJqbjOsrZuY4awVYBgfLYgY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fNzfk/tgsrYwb8IP1As3Tx1H1TIBWznNC6gn999ENhdul5v/odaaFVTduXfN9WdBl
	 tqTvDDpiWRsmh2G7dloqnvMFFBNM+oTQEzW5kkVXwZBQdadd/Jr5ettGN7EUpSaLh+
	 lcJi+I5eAS0XYxpkfMJLE5MZga0rTrZ1QbOPt2RD1dhzECq1/2Tz3NMMOiCHQ+bZYK
	 oCiXekBkwb8+yG1OjM1PP9T7OlooiqSzN9YIF5M1Za5GR8AJLOBGonPt8UkD8ri5wv
	 l/IMebzWLDA2bnpDW8YkwdoEghqtNgVyWH68kEja5+9muSkt4ZfgyggzkLQ5M/TyDo
	 vlz/dHemME1Ug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ADCA780F89;
	Tue, 15 Dec 2026 13:19:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C3F9413C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:27:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BED224062A
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:27:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fW04-4EMpjiV for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 06:27:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A0661405C4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=og1D7vE8; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=jo/P2pg4
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A0661405C4
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:27:50 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3G2Or2170125
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:27:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 0VK85s5H28ULJ+1O3u8RVJqbjOsrZuY4awVYBgfLYgY=; b=og1D7vE8I/cS3SBv
 U2xNrF42/OMV47hno3a//+G8+lj/EptL9Dq0IpuIr2+1vujhCZg2pCulXGstlNM6
 lVS2ktrIVKHYileWK0ZqPSgjm55phjKQcGkD7PMkxyNpahEWc/wQBK3gU7fFVVfR
 CrI+buUzeaQgJVEVgLQ2dShnhZBQtoQEQHIdUDlQjPGcKGYe4nvbUFJma1YAfkRR
 TQ74e1FeECSm2nuDdsFJ1oBjhIzDnlemvrJW5yV/6rRRrR/53rr9qHCnAIr6UdOE
 8McjA9bH8KmQF2BedfBOAa5fLYuqJfP7XR1BoTAiK8dsWLwbGX2yK86/vwDNFxM7
 yu3AVg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja8sd1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:27:50 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8e119cacab1so404120b3a.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 22:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797316069; x=1797920869;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0VK85s5H28ULJ+1O3u8RVJqbjOsrZuY4awVYBgfLYgY=;
 b=jo/P2pg4n53D6JPiGobs4+rm/IQORXWOpzRrcVBIs/SZLd7aitlHZjViCIIkPS9+Xg
 c+VG0vgZITmaTtn8pTHX0QL5PnB1PI1NNzX/6SEj7lpw304CV8aGQr8C0E1HQ94Lc5Mp
 jorMNE3lRFdnPpipLkSZt0idynlWGWeJ3c2Apvw7O6KI2hRHmNuPnG7tv+5md5RYRnNe
 0rO64qFELdR4Ev35MhBR9aMJECQesmdCClddIzkx52HGQSuPEaUwZ/1xmTjqnEhqjgrh
 +LOA9cXNYgB0gsqC0v+pxdtauz/Maup3d6UGVDaWuWvrEYK9v+03aZ3C2tnanIml1GPU
 b6QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797316069; x=1797920869;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0VK85s5H28ULJ+1O3u8RVJqbjOsrZuY4awVYBgfLYgY=;
 b=oV8DWeKdW/ahCMEcuN1uSxbSXBwgemosPY9U9KCwWepWTJxjOaBe5iGAY7jFiA5sKD
 hYs1PCkd4OVVBMNX+P0LPKYLE44DkN3uCLqY9WmcrkjiOp/WfBBvE7KGU4bEtjIfwxU+
 LJ3qtwXb1izhNSlrhC+F0PPmMYgTaRYsrlQ4bhqIZ5Sg01/cIhYKEqXwOr7+pfZk9S6f
 TSF1VINFnECwnIxLAPJVBsqTVA+hlhqag8P+wWPjovgb87sO2Hr4aWrIyyyHGtOsHCJg
 V9Db7Czn/5dddF0YhZCZEF9A9wVFcwiLKstl5Myp61gAYEG+XaSL44X9VzWAEb0g6MmU
 7iTg==
X-Gm-Message-State: AB4q+uHdTWNwv1BwEcqvfY70OF5z/5776o2ysrb8hGOEHOWgvGHTh161
 o1J6R+BnP/qjpM2kIubjTRh/SUhMLKsXtL19BzoRUKA6b0rVugzZUAvZrW7J5sHoZ+VIsNmXWmg
 ZJPw9vBpjj9Q/iao/DGnhptsxiroc4kpsj+ir9bRyR9FOObDqgixZTCbbbtFbmnnVPaPT0EQ=
X-Gm-Gg: AZFdTZcH5mmoy0M8xfAm8/sQwjnS+gZdTUuJXWTtFSCM5W77RPakZ4a2SOuMjYOQeqd
 1QqoP4Cp4iIuyjXNtorW9g74c97XINK8jg3UnS+mYLVDKlBzDDlGcj4f5a3ast2ssFAZQxtkKkd
 zA5JqHQV4hPJod8Goq9Usc3t3Kmu4e+kEGtywRxjrLOiJQEG4SHWE9Ua5QT2RJbPE49Fm1Mcgjp
 A598YVZdKSFONESBq8TrJPW21R9mnhHXkaNRccdEo06Oa+vkdr98+3UUPZsZCo4ATb5/cu2Nl4r
 yqxwMIZYSoex2lDTZWofSnVpO2T4AGTeHVYy91Qh3R/AQ2rwQYsOEU7ON7Pn+mz6mxUY6nMkY6O
 wmZ1OtAbBnL6IUjREysbi+zwCceQ901OpGMBzFmYnVc7qCJUzwOYx2INPFIxFVJERUaM1AyOmMe
 pTi/6iR8Ek
X-Received: by 2002:a05:6a00:1389:b0:8e1:4e60:edb3 with SMTP id
 d2e1a72fcca58-8e9eaabb514mr6745164b3a.47.1797316069308; 
 Mon, 14 Dec 2026 22:27:49 -0800 (PST)
X-Received: by 2002:a05:6a00:1389:b0:8e1:4e60:edb3 with SMTP id
 d2e1a72fcca58-8e9eaabb514mr6745139b3a.47.1797316068786; 
 Mon, 14 Dec 2026 22:27:48 -0800 (PST)
Received: from [10.151.41.0] ([202.46.23.19]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a59fe63sm803639b3a.51.2026.12.14.22.27.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 22:27:48 -0800 (PST)
Message-ID: <e5322f6d-632d-4533-b334-71bd666bc9ce@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:57:37 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 6/6] spl: ufs: add partition-based U-Boot loading
 support
To: Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 David Lechner <dlechner@baylibre.com>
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
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Martin Herren <sputnik@on-the-web.ch>,
 Julien Masson <jmasson@baylibre.com>,
 =?UTF-8?Q?J=C3=B6rg_Sommer?= <joerg@jo-so.de>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Denis Mukhin <dmukhin@ford.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>
References: <20261205-spl_ufs-v5-0-307188d68995@oss.qualcomm.com>
 <20261205-spl_ufs-v5-6-307188d68995@oss.qualcomm.com>
 <4c3692b0-e21f-4463-be99-9e1c7025671f@baylibre.com>
 <CAC928Ha+uxwkKPQQamkvP=ewE3Omz+_RNehbLb=4bTNgnGsp6Q@mail.gmail.com>
Content-Language: en-US
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <CAC928Ha+uxwkKPQQamkvP=ewE3Omz+_RNehbLb=4bTNgnGsp6Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX3fZsa045lkvG
 AfkEuEUyPBLC1F5ymIpSvf49CGT9bGZexvd+Aetz7Nk6zzRko81uusj+iAECu0pcosAWXFHJ1S+
 2jKGr4mGAT6IFDd0qzXklDD5PUC8PRM=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b20dde6 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=nojTMGAXpy9h5npH3aIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: k8IjybXklD6bVRbgABBD-4EYd0SDNqHe
X-Proofpoint-GUID: k8IjybXklD6bVRbgABBD-4EYd0SDNqHe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX2qFUTZUD7jSL
 8uo5voqukN6gzO3+kHrIw6qgk6A2ro0ujbkj1+kFbOYJRcyf5xpUeBqe6dFV+4KlM/3rcPGzB4F
 /f8tK/UEH2ZHmjEV+lMSZwNX/6SYlLjkopsNiofqVOqO7DKg3gK5UHiKgmFofDEK+cbVmowjgwY
 KpFHHGhTt38V8J9Ja9UBx/kOv7DfgoX/7GNfmbSSwnQnk2DErqTT0tpYW6Tn7mPMAZ9bVDShK82
 5DtkAVUPceNY4CI+D427VwmDzSYHzOxMHYzEEIMwgvnciHzjPhWtYTMNEKgnEEAjkT4zbOtQu7E
 TlDZd94lAYWXEcOGcjUao7s0vEDUniXVKXJc6oCW6ozlEeBHUdiSqt4mS73qugab2EYu9gsnQIG
 r49sBvby/wJrmzAKHNazrB2BG/+QVj3HbbnxpRjpN9wGosME1RY0jAiKZIef6LUGwdVEuTMPzhb
 uBKbeR4vVhaJ7WZAUbA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David, Massimo,

Thanks for your feedbacks.

On 12/10/2026 12:53 AM, Massimo Pegorer wrote:
> Hi,
>
> Il giorno lun 7 dic 2026 alle ore 23:13 David Lechner ha scritto:
>> On 12/5/26 5:30 AM, Balaji Selvanathan wrote:
>>> Refactor spl_ufs.c to load U-Boot either from a raw sector offset or
>>> from a named or numbered partition, depending on the
>>> SPL_UFS_RAW_U_BOOT_USE_SECTOR/SPL_UFS_RAW_U_BOOT_USE_PARTITION choice.
>>>
>> ...
>>
>>> +/* Find and load from partition */
>>> +#ifdef CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION
>>> +static int ufs_load_image_raw_partition(struct spl_image_info *spl_image,
>>> +                                     struct spl_boot_device *bootdev,
>>> +                                     struct blk_desc *bd)
>>> +{
>>> +     struct disk_partition part_info;
>>> +     int ret = -ENOENT;
>>> +
>>> +     /* Try partition name first if configured */
>>> +#ifdef CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME
>> Kconfig always defines string options, so this is always defined (dead code).
>> Most compilers should fold strlen() into a constant here anyway, so we should
>> be able to just drop the line above.
>>
>>> +     if (strlen(CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME) > 0) {
>>> +             debug("spl: ufs: trying partition name '%s'\n",
>>> +                   CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME);
>>> +             ret = part_get_info_by_name(bd,
>>> +                                         CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME,
>>> +                                         &part_info);
>>> +             if (ret >= 0)
>>> +                     debug("spl: ufs: found partition '%s' at 0x%lx\n",
>>> +                           CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME,
>>> +                           (ulong)part_info.start);
>>> +             else
>>> +                     debug("spl: ufs: partition name not found: %d\n", ret);
>>> +     }
>>> +#endif
>>> +
>>> +     /* Fall back to partition number if name lookup failed */
>> Why? It doesn't seem safe to assume the default
>>
>> CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM=1
>>
>> is the correct partition.
>>
>> Would it be better to just fail if the name is not found? On other similar
>> code I've looked at recently, it seems like only either name or number is
>> allowed, not both.
> I wouldn’t do it in either case. What is the use case?
>
> For MMCSD, the sector, the partition number and the partition type are
> alternatives in a Kconfig choice. Moreover, it would be useful to have a
> common semantic and options organization (and naming) among supports
> (UFS, MMCSD, etc.), if possible.
>
> Regards,
> Massimo

Have now made part number and part name as mutually exclusive configs, 
so either part num or part name can be selected at a time. Have posted 
v6, could not get lore kernel link for it. Hence not able to paste it here.

Regards,

Balaji

>
>>> +     if (ret < 0) {
>>> +             debug("spl: ufs: trying partition number %d\n",
>>> +                   CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM);
>>> +             ret = part_get_info(bd, CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM,
>>> +                                 &part_info);
>>> +             if (ret >= 0)
>>> +                     debug("spl: ufs: found partition %d at 0x%lx\n",
>>> +                           CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM,
>>> +                           (ulong)part_info.start);
>>> +             else
>>> +                     debug("spl: ufs: partition number not found: %d\n", ret);
>>> +     }
>>> +
>>> +     if (ret >= 0)
>>> +             return ufs_load_image_raw_sector(spl_image, bootdev, bd,
>>> +                                              part_info.start);
>>> +
>>> +     puts("spl: ufs: partition error\n");
>>> +     return ret;
>>> +}
>>> +#endif /* CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION */
>>> +
