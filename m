Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D4B4606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 06:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WARYASRN;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aI8W2w6G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HFruWXcu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5638885924;
	Thu,  3 Dec 2026 06:24:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SImXZGRp2Coh; Thu,  3 Dec 2026 06:24:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3C173858B2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796279044;
	b=jj3UdWYr7mX1FM07rAwZQARasLw63kccWJh0MU4HOn74UX5gxKpumtH+P5YOVARymqmn
	 RHhfXHLsKLhEyM2ePeH3uBmVPpgGAVEbxaFkArpkeQvcPMy6PhsVP0Bmg90R455zpN5y9
	 TW+4SSq//EJg7ey/g+r9vwtLDlOmlJkkVKcqoi0caooVxQFLsgczEZ2ZBNqTeUBJm5gTh
	 lOuToCSDa3yXw8pO4wpB6r9a14u+VklE0Wb+vkw9SIEPAqTc2320g9YehzGWgXyDL1pXy
	 XUM9s98cKV+R0rVGsKjyFrg2m5UtKmw2o7j3CRVzin8nLEpbF5UL4LPGtXs0Qxb+qRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796279044;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=lOTlDxDypOeGlUyOWTQf8HzUKs9EmqURBnJnx1qND44=;
	b=B6BHxmbaix0npfmz1F9vBw/xTVTjoeYFVc2i8OdmXZgyR4KJUWvQT01gn+9GoMWX7d2n
	 17ipIvaDTVA7Y9CYa3Qonom0MttBWmjtTsH8F9PpSQOLwhAuvehSeDnT/OnvZtp09+ZvS
	 WzuFzD9lfYgymDbJrAxIp2Xs19nkvA0luORud5bxia2yS821HBlh7RwcVKCZbb5DEe6cM
	 ToSG30ArTPyjYHfGClaKyIpzTQh6j9Qt4rKOxJ1GnPq7z2/LTfqJknL9VSWuTp3vLqDX8
	 SbdHY2mZnSK6h536yL3MnzoYM7k/AfNKRxqezqKFawBZeRoPF/HUL0hf8lINEpxJc3A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796279044;
	bh=lOTlDxDypOeGlUyOWTQf8HzUKs9EmqURBnJnx1qND44=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WARYASRN971NOwqMQ2hAm3Aa2G6IUUzbNjw5sKcrinNtBBRqcTz361ptMThaqPR72
	 wwp203C876zBtqTsXE9woY0+itjpifAi015p4s2Vh4KVlU/gzxff7WNA+pQjw0FZlR
	 DcxizcV+sae+LjrF3WmCkT7zpW5PLGlsUIwuQ9dQlRYyoJZIeFe7M07oKrUwC7VrU1
	 /v0f0HdLc6f2wc6wRFGh2WjvwavX0bV96albPWyaSfnhW8UWJwYRRWgEHFZd37c91Q
	 IbApSKmLIITLyRHZxhSjO2mjc7HP9/AA8pwf+7Sga2D/xZlITeCRpPhL+Oz/MTaOgw
	 sh1NjaMkXIygA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3C173858B2;
	Thu,  3 Dec 2026 06:24:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1CF073DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 06:23:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 02AB440A51
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 06:23:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MrynuXRaQwER for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 06:23:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C11E340A50
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=tyler.baker@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=aI8W2w6G; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=HFruWXcu
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C11E340A50
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 06:23:57 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3365Ap2190949
 for <u-boot@lists.u-boot-project.org>; Thu, 3 Dec 2026 06:23:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 lOTlDxDypOeGlUyOWTQf8HzUKs9EmqURBnJnx1qND44=; b=aI8W2w6GjnVJBit+
 SOxHNq4xVqzasJTMOFTGFLoSaBK+tI1oG41fIp2vwVY+jY+nOuLoXUhcSKsZ08lg
 JxtpKxSOM/MfAKQZFuhjp7ow43hvD4/PAdGo+8V+KKlQW6m9C7y9IeX+6v9AoOJ7
 HoHYmzctHPCHcExZ8YndkExJB3qyUWg9MC4AMPPpwur5XIZl2kt5h+dT2Ne+i816
 rsMWncJRCGy7rphGb0oOb6mZn1IrbwtPQgAvC1O4PrDNaaPLkWJwP4CjzmF+2ZX8
 vR6Mowfv/Vn6NZj0jK0zJumeXPwKAMLGsHeUdi0GZzoYxEreeBRfOt09NSeDhh7z
 we53Hw==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypbm1p-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 06:23:56 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id
 956f58d0204a3-67ecf333318so474969d50.2
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 22:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796279036; x=1796883836;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lOTlDxDypOeGlUyOWTQf8HzUKs9EmqURBnJnx1qND44=;
 b=HFruWXcu4COMAqj3RPGRpLPhHNqXPJAOxZjUJG0Ztwn95a8BawaL+CHksEXNKt7eaj
 8P9Jj71arAA9nL2oCHfhcQNPJGEbgtd3g1A6g4s4fg4YJbFxCz6LCwpZlKJ+cE/ytyki
 ZSSIZ9mkF8YgUZLH0dG7qPX41S9w7+EZOtr5Bme+gxniMqM+dWfxoSRFlGZg+8ArMfHB
 t0f+YyvRGINuloia19YzGZKYNMSiQl9GKtoi/luIQetNlrCmvpdy2mt1Vf9l5894R8WT
 CPA88PGGZ2ErUre1fJLP8p9gSWS+nWTjfekRhfGQiPMJJkSA8eqhXzBUW93XMHV29AFG
 qL7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796279036; x=1796883836;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lOTlDxDypOeGlUyOWTQf8HzUKs9EmqURBnJnx1qND44=;
 b=Y2Fm/YONuUyJD/kouU3DWz0jD6Opmywsh6YIwu5GJ6BjX5gbzzyJgKepoeJZbEDGBa
 fY+f6jrIfaGp8G+W8c7OehTeRwygESXypnV58MY9FJuWdcva0nT1vZr4CqbGPPE8Glxd
 6aNbgh20rUjBXHjCJ6pu6eUAHOlSkla+riiDkem+TUTDkfdHfnJV2Tky5ntjyUoNLLg9
 XX0EpsS0hQAl/PJ7qD0tgQJP0OLR9PTKFmSkwKFWiZGS07THgjcuAQaEsF3mY3R9/x7g
 JeKvFHJI9sUpQWzAfrB3J806t21iP0b5f1Cc9rKxjnHG3at1OVU/f/xKWpekHZ0x1Fad
 KecQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFB45H3S87FWtG0t4zDYo+nSRo6r2l7dwgaKliPNzGyd9pj5hJaPje/ntJlvQmSUUJTFrb8Er8=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+0bCVQsMbr49dleujGjS2mREENF6i4i0tlBZ12e0yyuf7VUSGx
 iG740RVLKaQZhyi4VxR3T9S+mmos/LHSmbY67WomiJOH9McCHDMMXb9RMNQSog7bIusaHCMt6s9
 eTNcAG6WqHgv8tBNgYbrdSRecSpwe/IwhjtFeX7DfAbl8nioK+YCWKUJZxrGaG32H42nFjWM=
X-Gm-Gg: AZFdTZeI9Vk8eg9AVXlmLtahKBIHypR8FtVDHxDOyrJHhGJ6IQero2926I6xXEzU7fT
 RODEBAX5BeV1aDFlVWZ8beXJas2unH2LThpk7e/wyuO5x3V68GFPPto0kUHL+Q5I6Fw7GfZvf8x
 oIxNI80zyjpbhAt3hNi1Fab/1fyeVDM6afltzoku6/jFwem7B/DmaCaLbPOOYaZMq0SXf/MI8bC
 7CcMWFaPdLyEe1sPd8zIrvv4vD72CcSGJRM5GqdG1T/wv5xuqoZ+B2kszfUf6FbyZkb2w32p4Iv
 hX1JxKGeG8QKX0+oNA21CaCWMrVnomLHIyWttkz9M34VGFlzX4RPBzFBLvrFPdTyHrYp8PDhvpE
 Hf/OMCLw0RfU93w/SBHy0WoQNuLlgDcbJW2dY5IR+6LPlriZkVHhEe/FyRgNcxdwNIBwiUR0bY5
 Te6lYN8wNIKt1x+StNeGvmgGsSvqZGGV4PzFJDVp8PgzNp
X-Received: by 2002:a53:c708:0:b0:676:8c05:8426 with SMTP id
 956f58d0204a3-67df44961a9mr12465719d50.130.1796279036080; 
 Wed, 02 Dec 2026 22:23:56 -0800 (PST)
X-Received: by 2002:a53:c708:0:b0:676:8c05:8426 with SMTP id
 956f58d0204a3-67df44961a9mr12465702d50.130.1796279035255; 
 Wed, 02 Dec 2026 22:23:55 -0800 (PST)
Received: from x2e.localdomain
 (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67df3378f59sm18391790d50.14.2026.12.02.22.23.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 22:23:54 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 01:23:52 -0500
Subject: [PATCH v3 3/3] board: qualcomm: add Arduino VENTUNO Q support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-monaco-ventuno-q-v3-3-a244055e5e5d@oss.qualcomm.com>
References: <20261203-monaco-ventuno-q-v3-0-a244055e5e5d@oss.qualcomm.com>
In-Reply-To: <20261203-monaco-ventuno-q-v3-0-a244055e5e5d@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Cc: Tyler Baker <tyler.baker@oss.qualcomm.com>,
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>,
 Pavan Kondeti <pavan.kondeti@oss.qualcomm.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNSBTYWx0ZWRfXwXl4APYcXt3M
 oSNoteM/zE05FekkSQ+qJNsBzQRJXK4DxjY+RCNFCwNtpnyoUxbBzkxlwjcPMgQqislGSGCEpw5
 JlCYUsoHVYQN5tttk/2qxDmalrwkTyQ=
X-Proofpoint-GUID: _c5PLzHCrZh5UOLt4fRZ1KwYsg4kC9sG
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b110afc cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=UXIAUNObAAAA:8 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=n2mhLQ_uTNpeIWZHs_EA:9
 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22 a=a1s67YnXd6TbAZZNj1wK:22
X-Proofpoint-ORIG-GUID: _c5PLzHCrZh5UOLt4fRZ1KwYsg4kC9sG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNSBTYWx0ZWRfXxC++o9mnqK74
 U8wW1NGlVkkfL93k487XIntFV7HNTxD8mwYGCfpkrqzWcTAThnLjb6J2zgjOfI6btpTf0dwfJiF
 RNl2elMwUOoaVFQrkr7IDHCO3Mpjbx+QYk6Zt/WgpO7dF5egnNg3L/Bpz3ZUBjQhRpsj2IKMrJZ
 Ov3sPYggHwZ3r9JaqMCyGrT5/teZYnD3oRx0oZ5jMb5iyDybsKMc8Y8XUVU//271+yppqLHMiw6
 9uawFSE5xxaTqm3zqybLJ0y4gdaEn+veCf+qH78XMjzMnA194s1U2YpWknuQeUKJSKgMZM/AAg6
 GehjeVNN7jGalTZAXukd4eZECDOG+PBiagafDnLXjyuE1LT4bvH7yx446ZYjognnOLs+VFgYIDd
 umMBP9yTUcVj9yRMCQ2TaXKLzdrR3z7QHWMvIJUR8figVXdQKzZGhteBPlejWmqVdx121+V95IV
 0uhfSqOjJFNmO+VefJQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030025
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Arduino VENTUNO Q (QCS8275) runs U-Boot at EL2 as BL33 after TF-A
and OP-TEE. qcom_defconfig with tfa-optee.config already carries the
drivers it needs; what the board adds is its device tree and the move
to a Cortex-A55, so that Linux brings up all eight cores.

U-Boot takes the RAM banks from SMEM, which do not exclude the boot
firmware carve-outs. Rather than a board memory node, they come from
the reserved-memory nodes that "arm64: dts: qcom: monaco: reserve
firmware carve-outs" adds to the Linux monaco.dtsi, with the
dts/upstream sync that carries it. Until then U-Boot reports them to
the OS as RAM, and only a kernel booted with a DT that has that change
keeps out of them.

Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
 board/qualcomm/MAINTAINERS              |  6 +++++
 board/qualcomm/arduino-ventuno-q.config |  4 +++
 doc/board/qualcomm/index.rst            |  1 +
 doc/board/qualcomm/ventuno-q.rst        | 43 +++++++++++++++++++++++++++++++++
 4 files changed, 54 insertions(+)

diff --git a/board/qualcomm/MAINTAINERS b/board/qualcomm/MAINTAINERS
index 3767a2a7949..642ec117828 100644
--- a/board/qualcomm/MAINTAINERS
+++ b/board/qualcomm/MAINTAINERS
@@ -1,6 +1,12 @@
 # This MAINTAINERS file is for folks with an interest in a particular platform
 # or board under ARM SNAPDRAGON
 
+ARDUINO VENTUNO Q
+M:	Tyler Baker <tyler.baker@oss.qualcomm.com>
+S:	Maintained
+F:	board/qualcomm/arduino-ventuno-q.config
+F:	doc/board/qualcomm/ventuno-q.rst
+
 QUALCOMM DRAGONWING QCS615
 M:	Aswin Murugan <aswin.murugan@oss.qualcomm.com>
 S:	Maintained
diff --git a/board/qualcomm/arduino-ventuno-q.config b/board/qualcomm/arduino-ventuno-q.config
new file mode 100644
index 00000000000..9d48cd00e7f
--- /dev/null
+++ b/board/qualcomm/arduino-ventuno-q.config
@@ -0,0 +1,4 @@
+# Arduino VENTUNO Q; use with qcom_defconfig and tfa-optee.config.
+CONFIG_DEFAULT_DEVICE_TREE="qcom/monaco-arduino-monza"
+CONFIG_BOOT0_QCOM_BOOT_CPU=y
+CONFIG_QCOM_BOOT_CPU_MPIDR=0x10000
diff --git a/doc/board/qualcomm/index.rst b/doc/board/qualcomm/index.rst
index 56b8d894c2a..85b01f7bf6b 100644
--- a/doc/board/qualcomm/index.rst
+++ b/doc/board/qualcomm/index.rst
@@ -13,6 +13,7 @@ Qualcomm
    rb3gen2
    rubikpi3
    iq8
+   ventuno-q
    phones
    rdp
    signing
diff --git a/doc/board/qualcomm/ventuno-q.rst b/doc/board/qualcomm/ventuno-q.rst
new file mode 100644
index 00000000000..192cff7fcee
--- /dev/null
+++ b/doc/board/qualcomm/ventuno-q.rst
@@ -0,0 +1,43 @@
+.. SPDX-License-Identifier: GPL-2.0
+.. sectionauthor:: Tyler Baker <tyler.baker@oss.qualcomm.com>
+
+Arduino VENTUNO Q
+=================
+
+The Arduino VENTUNO Q is based on the Qualcomm QCS8275 SoC, with four
+Cortex-A78C and four Cortex-A55 cores, and boots from eMMC.
+
+U-Boot runs at EL2 as BL33 after TF-A and OP-TEE. XBL loads TF-A BL2 from the
+``tz`` partition and the FIP from the ``uefi`` partition. TF-A BL2 must already
+be installed as described in the `TF-A Arduino VENTUNO Q documentation`_.
+
+.. _TF-A Arduino VENTUNO Q documentation:
+   https://trustedfirmware-a.readthedocs.io/en/latest/plat/qti/monza.html
+
+Boot CPU
+--------
+
+The Cortex-A78C cores implement pointer authentication and the Cortex-A55 cores
+do not. Linux brings up all eight cores when it starts on a core without
+the feature or runs with ``arm64.nopauth``, so the board configuration moves
+U-Boot to the first Cortex-A55 (MPIDR ``0x10000``) with
+``CONFIG_BOOT0_QCOM_BOOT_CPU``.
+
+Installation
+------------
+
+Build U-Boot with the TF-A/OP-TEE and board configuration fragments::
+
+  $ export CROSS_COMPILE=<aarch64 toolchain prefix>
+  $ make qcom_defconfig tfa-optee.config arduino-ventuno-q.config
+  $ make -j8
+
+Pass ``u-boot.bin`` to the TF-A build as ``BL33`` and build ``fip.elf`` as
+described in the TF-A documentation.
+
+Put the board in EDL mode and write ``fip.elf`` to both ``uefi`` slots with
+`qdl <https://github.com/linux-msm/qdl>`_ and the board's eMMC firehose
+programmer::
+
+  $ qdl --storage emmc prog_firehose_ddr.elf \
+      write uefi_a fip.elf write uefi_b fip.elf

-- 
2.47.3

