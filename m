Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB3C606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=K7mErj8h;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UT49y1XF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ANmKZHKp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BCA8360867;
	Mon, 14 Dec 2026 17:19:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CcXqun0tDthf; Mon, 14 Dec 2026 17:19:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C609B605EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797268777;
	b=VEjuKqUlSHvfLdRrTPY3SNs81WqADojTdOcrWvVU2d4hCdedp5pD6R7FyutFqkoVk6q0
	 j2nm2zSNTfs4yTVlvF9PfdJZ53gBYbyeiwI9xUJ0SUgZAgvwUdhRuZnx1KW2eD1zAcJHM
	 QaYOkpn7z14+HO5FbQSrMfFncyZmLjgB/edt/xRjgGg78ijRFfaiMSncA/vcpDTPiWrsZ
	 N7UohkxAef3L/B2Jp2/53XlI8cSUWuqfeSV/Utbsg5vsFVDwKnojjH2finAYfy8K/XgRj
	 6QXhNqcxixEj8YYFiowKuJZwcSJ9CAQ/S08eq3I03J1g1kaX3l0hA7rp565WiOb1tBw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797268777;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=IFe0nFzYfR5PIb8ErD9WTSD4RvLx/tz5yaxvoFAtwxw=;
	b=HGiev5e93cWj8Fgi0Uisc2li2t0JGNSggb0sUjTv8MI+wGouijjUq+m/QpkDRIrffyl1
	 uFXsdfo+fqkEaxNmRQSD2k0ny7DU5PPLNH8GbQetvY0csQYdtCx010cTLKyja5JBI0llH
	 Ke3ozypr0wxfcH22g0c2j99DjvKNa6+v5MvkuRiOqQ3ORSH91LYnLtQpFymnCXcWH/IPP
	 hqIn5yVQ0brG999hAaRhGIhA+JaqmBNdzuP7jerH3IGowmPi7QooXowPHKtAPPSIcDwTQ
	 v7CGDmUEuUD1HJbL17zcM2B/05AiVUE3eSKzcE5nCECXBlvQP9XhBrmqs8LxipqiNRg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UT49y1XF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ANmKZHKp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797268777;
	bh=IFe0nFzYfR5PIb8ErD9WTSD4RvLx/tz5yaxvoFAtwxw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K7mErj8h8I9vN1fP2htESoNaJClLlHccUYflZBdD9Lo5Zo+rjqihW6v6fS8Lf39uT
	 4boD74vFVE1HEh506X1eN8c64ZmbphhaYOukZ03B0r9+tSgZ9RPSQimyrZcv16DM2h
	 VVMQwxvXgeT5bHp8deoay7onet77RAuNaaZQ097iLON64lrR4ae6xtE8gftNTKEkNJ
	 sbdGehBPRe2KYa8i3g+Iejh21We7+oZX7w+JfdGYUtjKePfOIoAw2FVW3vDz1f8IQn
	 mC0Lw74FZDlfKitHuRpY6nC9XpBq15nYbIWFNAdN/JOITYkT42QIAre6bb/1qHcpce
	 0A2DJGEz6ns6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C609B605EC;
	Mon, 14 Dec 2026 17:19:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D07CD1BF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:19:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B6FBC605EC
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:19:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Odpn6TzTILoX for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:19:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AE990605EB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=UT49y1XF; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=ANmKZHKp
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AE990605EB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:19:35 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGAv1P1464888
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:19:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 IFe0nFzYfR5PIb8ErD9WTSD4RvLx/tz5yaxvoFAtwxw=; b=UT49y1XFT4n1cROi
 +TqNHkLexjaTsgq72QpmVbE6p/l3EXuZl9kmIft25VeTacoeGdOuVyHxhJyhmDCx
 qhiW9prgVydlFjDPXyLHOKGwy/4ymixcxvuRBU9U2e8sgkv6oN+PpuyemYWX8WDz
 OfM5hA77K9a7DCCuA5XLpHTAN9mEDTfstVzItvSC4wVgCIST2ceO3k7VcwLFAMHO
 KHHHL163RSZ9p4WWWXOMfawoZpToTggzKuymAGEX2cJ/YtpKLoS6/d07gNwhe8UA
 RnUGVCQVew0gwO4PK0H6oOcktMlJMh7vol8TopQRngJmBkqDSvApsfCLBrgkK+WJ
 Pbgjcw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpj3m1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:19:34 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f02c63901aso29930635ad.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797268773; x=1797873573;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=IFe0nFzYfR5PIb8ErD9WTSD4RvLx/tz5yaxvoFAtwxw=;
 b=ANmKZHKpPSUEotnSI//OGCvYsgc57ZLwPGQ9LL9PgYQGatJyuOeU3K6k3xRiEiAmKh
 n4hiCeVvM9HDCbmcTqgtP3JP1vffhveNkFv1gkJz/2Hb9ERI2WS0kzw7tesNFb4N4r5M
 efgtstCqfoAwAz0wr8zAtNqhb4wLw1jY2o8VIHuMjw9a3mYX4lTilBDRIi76u9fAK29h
 7hot9ogFr7gVtkSU7nctJQDeDs35kiuNu56m/kRblo90utVxoT2VFCXbLvFNyh2WTAZv
 6LFW+Jf9htouhb/XiRlbjr9OEU+aHSzDvgsLqXTQkDyh1ZLoCQIslsTgvqjIKZk5S7W/
 BAlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797268773; x=1797873573;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IFe0nFzYfR5PIb8ErD9WTSD4RvLx/tz5yaxvoFAtwxw=;
 b=MPEjl3C+j3+oEFQppTuB7AScnsGd0fMwEcU+jUyQlfQ4ukjh9rpg9lu/xYK5QXoKi3
 WPVEXKTpl9+uEoc8458BxnK9Z+01MfwoKFpta7y+JULUNic1FHaeti9smFP821KFh4Ni
 tRLKVg1sEiBl21Fo3NZoBPSlOvQqCm3H/JaeWLoTUFrBuPYVwYMTqajlOXpQ8ouwMR4F
 kMK6ZPBgOjtxU3wbcOJdihXLZPlE02xqUfToh1pLBiOAeo7D31ykJ9QGqDmCcWIaLB/O
 4xL3Y27xNJ/sl+IzxHGZctCMAJlUeU3h8wze/lE41/w3Eszx/5MPeht/mMwOCbKDN1pQ
 iIEw==
X-Forwarded-Encrypted: i=1;
 AL+hErHvyDoAiydn4y10E5t3r8h2ag+sLUvHsr4CoSpJk+kiSw485zG2RnZ7YZ84BGaQOjGxIXNY7Hs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHEHT27Gf9ATe1sdSYHWxSRVYc0ErulN2/vB7er04lQbTMEfxAv
 45gQTDDOyKUowFBZfwbWyDCxTBgUx1h4D9BNuRJqZQW97OcpW8wsXc3YZnT5+3Jk+noSm0ifx/R
 Dd/limItC2/Lx8av6WvUHJBa1AbBEN24xd3jnkuVEqTFgUwvTNw8nRQ4kywVyGx2U72ZxnRw=
X-Gm-Gg: AZFdTZeZT8Z9kJra7piRN8KB75lefp8gSaDL4bpTf9pjL5iCnOXslzMDZiC4XIjjetK
 Ug4icZL6z3ofVnaf/0IhMOW3My1UZBnQsOMSZqWBlCsjMWHhdtuyUT4qOwO91UosJYMeBQBdHmn
 LHiuwE0Wl1LvxlISeGHmY3A+u73fOzk91o+shmPe3rN0W+KyQ+AoMHrmvjqYX51Al/Zjmeemwjx
 36bCtzxgT93oFf2leFk4WHdhg4NjMoARXNRhezazRa4GmHbmmQZ/8rA8yUYZFX5B/uUmjqUQeBD
 Y4tvzfhJD7vf2DT0h7vWQiCKNJC1I9kY9f2QMZZ+s9kBHgCq5FXxV6wT6UUX/DIvYrX/4Cqoo4h
 Z1+1kD18bsu+XDCltGHuiqN6iPGioot2WPDe68C7x7gg9ViVQVG0t/NIIOmXB+Yav/L+fd1qWc/
 TN0Gi4S3CX
X-Received: by 2002:a17:902:f78c:b0:2ed:18cc:d3a4 with SMTP id
 d9443c01a7336-2f4a92db372mr55070975ad.46.1797268773311; 
 Mon, 14 Dec 2026 09:19:33 -0800 (PST)
X-Received: by 2002:a17:902:f78c:b0:2ed:18cc:d3a4 with SMTP id
 d9443c01a7336-2f4a92db372mr55070705ad.46.1797268772652; 
 Mon, 14 Dec 2026 09:19:32 -0800 (PST)
Received: from [192.168.0.6] ([183.82.26.192])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b3b712d9sm49212735ad.46.2026.12.14.09.19.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 09:19:32 -0800 (PST)
Message-ID: <c707cd91-68c7-444e-ab48-11af926b1951@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:49:24 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/6] fastboot: block: Add GPT/MBR partition table
 flashing support
To: David Lechner <dlechner@baylibre.com>
Cc: Guillaume La Roque <glaroque@baylibre.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 u-boot@lists.u-boot-project.org,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, Tom Rini
 <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>,
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Julien Masson
 <jmasson@baylibre.com>, Quentin Schulz <quentin.schulz@cherry.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, Simon Glass
 <sjg@chromium.org>, Sam Day <me@samcday.com>,
 Francois Berder <fberder@outlook.fr>,
 Vitor Sato Eschholz <vsatoes@baylibre.com>
References: <20261115-fb_gpt-v3-0-7ddd7ef832f6@oss.qualcomm.com>
 <20261115-fb_gpt-v3-4-7ddd7ef832f6@oss.qualcomm.com>
 <179510771079.2216103.16224552807473939977.b4-review@b4>
Content-Language: en-US
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <179510771079.2216103.16224552807473939977.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX7ZG0Btqrm/6O
 fUxx5Nem+9fn0o2P3oZq8c/qxtZRO0SxwNGcuDVhZnHQ3nIcIOaJwIodgEu/YBFKyaDMA/8W4ro
 n0N1+PjFvGPlPRqYvG56PJn89G+oFt4DJY36W2MvVJUivma2R0aGIr0IzzgTuSLoXSnoMTdjNvL
 60YtiLdNIDdqggTYZuf3dCygDBeXcsjNvNhGWIPjvHuvYB1FReE7ahkmFV6BUdX3wLmUa+pbc83
 4GZfLoibZeewuPAKwBaGcwhpFiMZJmFwtia04x2bzUrxxJq5eUIZN9am4loF2k6F7CNyj7GMTcd
 HeFspeaY+qga9xK9iRwfMKyt1iBIuZc5u95OI3pu5qMT4t8V4bGHE+WasFAfA5Z1YiCAVVNKS6K
 Ltn9WiPo42zo1lO4RNKGhRqPGFLpXL/MZCNeQdDiyMUgKYWUG7h82kxSSG+8dZjfrYiRCT34vCW
 2/4m1ZdDWol4GylruXg==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b202526 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=UbBS40COhCD5w9hEC/+/fQ==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=9vAeZxTk_qNd3TvaNc4A:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: _nDWn7d11YZ8m8patwGEgfYXQKqQ1KIQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX/ftSkTpv4ueo
 +MrumVYYhSyjINdUVapAEIFeWKaj+C9+Fzj3Ylg0sV6jxpcBTsz09sLoENvbec4jBz3lUxKp+Qc
 hAqrNuube0jFCjiblQMOQdwWJiC2Y8I=
X-Proofpoint-GUID: _nDWn7d11YZ8m8patwGEgfYXQKqQ1KIQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140068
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

Hi David,

On 11/19/2026 10:31 PM, David Lechner wrote:
>> Add support for flashing GPT and MBR partition tables to the
>> fastboot block backend. This enables operations like "fastboot flash
>> gpt gpt.img" and "fastboot flash mbr mbr.img" for block devices.
>>
> ...
>
>> +int fastboot_block_get_table_dev(const char *interface, int default_dev,
>> +				 const char *part_name, const char *table_name,
>> +				 struct blk_desc **dev_desc, char *response)
>> +{
>> +	char dev_str[16];
>> +	const char *sep;
>> +	size_t len;
>> +
>> +	if (!strcmp(part_name, table_name)) {
>> +		len = 0;
>> +	} else {
>> +		sep = strchr(part_name, '#');
>> +		if (!sep || strcmp(sep + 1, table_name))
>> +			return 0;
>> +		len = sep - part_name;
>> +		if (!len || len >= sizeof(dev_str)) {
>> +			fastboot_fail("invalid device", response);
>> +			return -EINVAL;
>> +		}
>> +	}
>> +
>> +	if (!interface || !strcmp(interface, "")) {
>> +		fastboot_fail("block interface isn't provided", response);
>> +		return -EINVAL;
>> +	}
>> +
>> +	if (!len) {
>> +		*dev_desc = blk_get_dev(interface, default_dev);
>> +		if (!*dev_desc || (*dev_desc)->type == DEV_TYPE_UNKNOWN) {
>> +			fastboot_fail("no such device", response);
>> +			return -ENODEV;
>> +		}
>> +		return 1;
>> +	}
>> +
>> +	strlcpy(dev_str, part_name, len + 1);
>> +	if (blk_get_device_by_str(interface, dev_str, dev_desc) < 0) {
>> +		fastboot_fail("no such device", response);
>> +		return -ENODEV;
>> +	}
> The default device goes through blk_get_dev() while "<dev>#gpt" goes
> through blk_get_device_by_str(), which also selects hwpart 0. So a
> previous "<dev>.<hwpart>#..." command can leave the default device on a
> boot hwpart, and a plain "gpt" would then write there. Calling
> blk_dselect_hwpart(*dev_desc, 0) after blk_get_dev() would avoid that.
>
> The same applies to the default device lookup in
> fastboot_block_get_part_info() now that patch 2 allows selecting a
> hwpart.

Thanks for pointing this out. Now always moving to hwpart 0 before 
searching the default device in v4: 
https://lore.kernel.org/u-boot/20261214-fb_gpt-v4-0-645c4b448c2b@oss.qualcomm.com/

Regards,

Balaji

>
