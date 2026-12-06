Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C6B606A32F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 02:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=H0U9fk5q;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HTc1ivcN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XOpMLAV2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A616A6063A;
	Sun,  6 Dec 2026 02:22:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jyAi5nV_Aebh; Sun,  6 Dec 2026 02:22:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 91DAC60629
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796523744;
	b=XI0F79dphFvUIMSoo8IieAkjnpf74mYoQQfPYjXQF813lBN+w7oIK1aFhkQUzW5/3T2q
	 5kvumSij9Ulhp9rPpVhxBW/1ln7VpzTHeGANVE2XxbfnpuPaW2gmLyDZQXBjfw/E7BGE8
	 PifohI2EZfopIN8q3CtkBkAKBaYoGYixgkulDvc0je4UEEdBoMcZjF9LNoTLDxX7kQLgt
	 UxEBwmZSjdolQrkIfjrVgh21DGxeMRxUMft/eRgBLw6eCTyJZjycJK7960gTOjL0KBaJH
	 5szcRztvN714+hpJjRHXVETwgtKwwtA8LXKdYflfPjHXotPgGBaL5YXilraeug0iATQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796523744;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Gi+X81ldl9tTXJVDyICHFTse5JPE0/p5NVtvmNf73PA=;
	b=mMgqJniBr1ZtxsbShZiQK8XEG68QEcfVfgjNUfy1CqmNQBpKmCOLTLkIkobtPRzLnVz/
	 549Qdv6pMSSZ6rMyHpRiDkQuKuR2AoBFJHfNPzA5ifhexPoosn/lohEwjSUJGZobfGvy3
	 rwRceklYEk1icd0jvGjMyaOC1H5Oy4lNp3UeonLqo2TTyi+jVOjXD2VQN/m4KG0xfRtV9
	 FQ+WnsDIuzpVLXLXr1y/Hr+Itns2VMZ+Hv3EKdGES6IBQa6Hd4OqIURBhukdWuSER6nto
	 1MtujtdKkS8/Y+JRd15dt8oA2bZu3TNN1JKuUXSnJQhr1oaJr6qmo00pJi4w5YpAsyQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796523744;
	bh=Gi+X81ldl9tTXJVDyICHFTse5JPE0/p5NVtvmNf73PA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=H0U9fk5qnZxQ+mfRsvtR9T2Im4oSwRtNaID60pHDVjMuBXMtDwM2lbRhGfjeFq8P/
	 jzmVPd7rDWGByz9BjgWemeXAfizuK64Zs+egtGG/koyl2S1Rd0x+nvj8GF8ecKfSUn
	 ytP4y+MgygjbaTN1kdckg4egqTRG3pZLiBTghjeup3NR2fhUwerlYseQW8HjujtSuY
	 VP/a/8nixBwL1UjYEXVRr4s/FEOzXWolj1HUJ4T6GKmpd9c9Gv9vsR7g7g0/UqcNjk
	 dxSFSJZZu0efWjXhr8NIKhcmfeCPyARSiRGIhhkIOm4LYZulVtIoGrRwO8J6n6mfvJ
	 /ihH0blKpWjRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 91DAC60629;
	Sun,  6 Dec 2026 02:22:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 20E9233E
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 02:22:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1330640730
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 02:22:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RPOK3QAEBZuM for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 02:22:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 000A440506
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=HTc1ivcN; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=XOpMLAV2
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 000A440506
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 02:22:19 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B5Na5A51346439
 for <u-boot@lists.u-boot-project.org>; Sun, 6 Dec 2026 02:22:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Gi+X81ldl9tTXJVDyICHFTse5JPE0/p5NVtvmNf73PA=; b=HTc1ivcNwyMcLmt6
 G/f54iIiOO6IyhC+UyWxx9JHBqKv9NC9dod2C+VdHRGQPGfY9KCVRUiKdG1Neekm
 3xrmpjHIi09kC2vft8nh1zoK8l9Oc/q1CAy/rRLf9+geBdaBgHdzy8GV8t774aDJ
 H45KF1gmFncUiQEyhMJO05U74AG/aE4697iuj/Gxa10LGL+62Zrl9Yqr8w6+e/NV
 ZEDu/jDZn2JMAjA6TqbXB9Tn1ykGhC19ISiiS5aSLM1IC9IQ6RjJNakSompHeRJP
 GUrGhdt3l4vAA96Marg9j728RV4g4bqblM9TI8Ih2Zt2G9l3vcD3T6k1o/SJ3Ccm
 LANmOg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshjjnh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 02:22:18 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-382af5cfc58so6199725eec.0
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 18:22:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796523738; x=1797128538;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Gi+X81ldl9tTXJVDyICHFTse5JPE0/p5NVtvmNf73PA=;
 b=XOpMLAV2d6tADMjUcJloRRzMiDd5yWjGNZv/OY9QJKojstIJIZYI+Pc8C/iHBxyYIP
 ATw/j89ZQghqru6ndTFeQytA2eUlGPOfGwwocWvBpr8F0GKjp23xe1RwnvT7PLRgPzNR
 lilcZ43L2grzWJ2C4Lfhul1EHYqK2ZJ4m1Vq5OzogMvhPKLa8cKJ936wznZZ0EkNoSwC
 5CoESAsErtYDpsgpPwp9a+YAe763x79TaexxX33eNqXxQ3xV3Mnsb6bOQW1Z+V4YdDL3
 vCej1wzYwKs6qgJ44m9tWZmEk3kAgpk2qpiJC4Oq4L7WhV2F6Ya5XCW9Sv5ZJoh8z3/M
 GF1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796523738; x=1797128538;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Gi+X81ldl9tTXJVDyICHFTse5JPE0/p5NVtvmNf73PA=;
 b=Rt7GA8i56fmAGyEmoferrbMjwRZsbq6qtdJ1ncI+/932SMo9S4bskPLzOKIa15ULvR
 WQZgUuCkhO9GdcJCUT7vFt61QVZmo5wD6+TcXnlw6jjtxNk+vDJ8AP2y0GBc9rieP4d4
 9j8hlyx3RknXPdX+9hdUlCYF7x/0A8HmiD+njfl9HfXqS6SDoxCwMUYrNGcS8RwCWb2I
 m22xNhU4D4+/GpB37Lodgor85yKMyU2D0fiT0oSSjIFgHdhK1Zxv8I96nGOsONvHHByj
 N0+FvBAm9SS+LFWbwFY9EpHWCQPsriOMZRRWenTl3doimk+unnzTAghSzClkuzQdKV2T
 u4vA==
X-Forwarded-Encrypted: i=1;
 AL+hErHoR6FMPzzrS8WtSLnvRUVKx9ZzCeDTFucbxRzdMHRE+SD9zWc8eJKEklIuoEqEmrVezqnkeSo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGCsDdTmy0SrJ3Ko8XUQ2TP3iGPqmI468V1x5tq0aSFJAP8Umfv
 VSYRbBf71V7oENiti69DLy04PxPBVE4u+/y5QDj09Jb052ur3odO4sllM0QfHSzojiGoo3DPt69
 OVogA0J+wNtsc20MFxDUmZbBdxz0giUu1xv7jdAPWx0tuFwv2FYE6so3HO0C9/yinn8OcVWA=
X-Gm-Gg: AZFdTZfhbhC+GCS5KVyGcXqPtkUH4qJW0LHdAPnNAvepqo2bDzXpC7mTFwLMQ/lE+be
 XxqI81DOUC3YFCLjcC08eYrRAOoscpNded2HX2XZe0TOeFhJhIM9hMJ7VeCmRV0Qw2cJrhQ3kxD
 M+R74NKDAIw9TCnwATPMnyuMTvOv04SWgNqfHx9oDDdT2UnsNUVLcvWDa4oo8C6R99EUfUIwxKr
 +kNImYVQJqIMfbJozYPqBtlIAnwzwUzKv6pmMYWvJ6ymYzJvyzF3GTosfivIFRarlJpEL/ePKUw
 3WzE66ZKbeYVgACtWUAnCWFPXr7eg4w6RClZE8e4CrBp1KvSCKwOLzaCRUzeywqREUOb/nmCVIS
 p1+8aADCXXyUqSEFaU8vu0yE27BcsDw4q/Cgc+f/PzijD2uuu+fnTUogZ+5qTlaGSdGFlJD1FzW
 kbpBjnkhdyY2+m
X-Received: by 2002:a05:693c:8804:20b0:387:5be7:7a7 with SMTP id
 5a478bee46e88-3875be70b80mr4527540eec.12.1796523737820; 
 Sat, 05 Dec 2026 18:22:17 -0800 (PST)
X-Received: by 2002:a05:693c:8804:20b0:387:5be7:7a7 with SMTP id
 5a478bee46e88-3875be70b80mr4527504eec.12.1796523737128; 
 Sat, 05 Dec 2026 18:22:17 -0800 (PST)
Received: from [192.168.29.107] ([49.37.193.185])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521c102esm25423647eec.13.2026.12.05.18.22.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 05 Dec 2026 18:22:16 -0800 (PST)
Message-ID: <37934fe4-2236-4603-a659-7c9498eeb721@oss.qualcomm.com>
Date: Sun, 6 Dec 2026 07:52:07 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/9] configs: rename SPL_UFS_SUPPORT to SPL_UFS
To: Neil Armstrong <neil.armstrong@linaro.org>,
 u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>,
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Carlo Caione <ccaione@baylibre.com>, Anshul Dalal <anshuld@ti.com>,
 Petr Hodina <petr.hodina@protonmail.com>,
 Michael Srba <Michael.Srba@seznam.cz>, Jonas Karlman <jonas@kwiboo.se>,
 Quentin Schulz <u-boot@0leil.net>, Kever Yang <kever.yang@rock-chips.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 David Lechner <dlechner@baylibre.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Alexey Charkov <alchark@flipper.net>, Peng Fan <peng.fan@nxp.com>,
 Daniel Golle <daniel@makrotopia.org>
References: <20261019-spl_ufs-v4-0-61432d0b258c@oss.qualcomm.com>
 <20261019-spl_ufs-v4-3-61432d0b258c@oss.qualcomm.com>
 <efa985c6-ce18-4d29-8000-b306b68e3253@linaro.org>
Content-Language: en-US
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <efa985c6-ce18-4d29-8000-b306b68e3253@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAwOSBTYWx0ZWRfX9cE53I+G5kpp
 /UVMJBT0NH9lCAOpvaVhUZ0HZ0VFmtx/fmOtiMzA87Ne/VmTjoBjYWsfq7Zl1ksPpjAnrCeiD3n
 bFXY5FUst+i932VeUx2e6YEqpV4TK3M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAwOSBTYWx0ZWRfX3F1CBG2Hx1nP
 jdw2ZUHuKzB9+AxTEYpPaClwzEad9u0P9eADC0g12GiSuLuO+fBQOnSEHkzEy7S3ftu+PMardeh
 48h4jfsOJ8aV8WKintt6oPcC0el+DrSFC5SFs3aU0iMiRcdeONPGpgIeMCMrCHfMyCBLdTnieOA
 mVHG7O4lqPODfkPQ0xJHAGaceA006N/OqjDrNmhE1Ob8Z2EQRLwQy/AckdmQEHK+aU2hg2F7kxb
 ToBZBFF42515Jdf9iZFqa0GF1aYsXfOia3J8ybSyX2bNLjiuDAa8X/tSbChtQjV//FX6MiYwhPu
 43Z7BcjfJw1zPYDrFeX7crBejpIM5MwSwM2IExspNMFXq/lk2ewTlMtEvYEc6lUk0dBhXNhe29h
 e8uYwI0MRiqJnYEJLuHDODRqB9oLUt75ueARFDepf6T6MUJwiMgksS2CeukyKQXFXJlcadw9kwE
 JXlUxOkQRel4IQmBsMg==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b14c6da cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=sOjuBiCVNkJtcKUikF57GA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=7_1SqinSBHQ4gxt8br4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: UxiwO2RKBlCMZDyUEs7bRIneRQZi_IxQ
X-Proofpoint-GUID: UxiwO2RKBlCMZDyUEs7bRIneRQZi_IxQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060009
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

Hi Neil,

On 10/20/2026 2:21 PM, Neil Armstrong wrote:
> On 10/19/26 12:48, Balaji Selvanathan wrote:
>> Update all board defconfigs to use the renamed SPL_UFS config
>> symbol instead of SPL_UFS_SUPPORT.
>>
>> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>> ---
>> Changes in v4:
>> - No changes
>>
>> Changes in v3:
>> - Added newly in v3
>> ---
>>   configs/nanopi-m5-rk3576_defconfig | 2 +-
>>   configs/rock-4d-rk3576_defconfig   | 2 +-
>>   2 files changed, 2 insertions(+), 2 deletions(-)
>>
>> diff --git a/configs/nanopi-m5-rk3576_defconfig 
>> b/configs/nanopi-m5-rk3576_defconfig
>> index 88b6d0f9e86..edb71b87a7b 100644
>> --- a/configs/nanopi-m5-rk3576_defconfig
>> +++ b/configs/nanopi-m5-rk3576_defconfig
>> @@ -23,7 +23,7 @@ CONFIG_SPL_MAX_SIZE=0x40000
>>   CONFIG_SPL_DM_RESET=y
>>   CONFIG_SPL_SPI_LOAD=y
>>   CONFIG_SYS_SPI_U_BOOT_OFFS=0x60000
>> -CONFIG_SPL_UFS_SUPPORT=y
>> +CONFIG_SPL_UFS=y
>>   CONFIG_CMD_MEMINFO=y
>>   CONFIG_CMD_MEMINFO_MAP=y
>>   CONFIG_CMD_ADC=y
>> diff --git a/configs/rock-4d-rk3576_defconfig 
>> b/configs/rock-4d-rk3576_defconfig
>> index 93faf09962c..96527c3faa0 100644
>> --- a/configs/rock-4d-rk3576_defconfig
>> +++ b/configs/rock-4d-rk3576_defconfig
>> @@ -23,7 +23,7 @@ CONFIG_SPL_MAX_SIZE=0x40000
>>   CONFIG_SPL_DM_RESET=y
>>   CONFIG_SPL_SPI_LOAD=y
>>   CONFIG_SYS_SPI_U_BOOT_OFFS=0x60000
>> -CONFIG_SPL_UFS_SUPPORT=y
>> +CONFIG_SPL_UFS=y
>>   CONFIG_CMD_MEMINFO=y
>>   CONFIG_CMD_MEMINFO_MAP=y
>>   CONFIG_CMD_ADC=y
>>
>
> I think the 3 first patches should be squashed as one once we agree on 
> the changes,

Thanks for the feedback. Have squashed first 3 patches into one in v5: 
https://lore.kernel.org/u-boot/20261205-spl_ufs-v5-0-307188d68995@oss.qualcomm.com/

Regards,

Balaji

>
> Neil
