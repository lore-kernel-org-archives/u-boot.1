Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D57606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:18:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GM+B7kiX;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n7ns7QID;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H95Biw/T
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 945DB40BDB;
	Wed, 16 Dec 2026 12:18:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KeI5zvjpZx1P; Wed, 16 Dec 2026 12:18:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C4CB440C1B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797423506;
	b=X2JZEJWdWx+Ko0AcUNPmVUtoqeihp66vLurspMjUMLUtrXW7XE6vM5yXskJY/zKoqcQ1
	 Erl5SMtPhq6pgqcuiBjfM5Q7R8D77B7SpKY1yp/N9kL9inaStkTHp4IhJJlmPc19C+t6n
	 jJW9L7ydiean3UdBb/1UyB9/rN+NDXi4yKB0B/8ObHGIHaq66+X9YAkAb29g8CK2yTk9t
	 vxojA8mUZItFfurldzVG+zGDP9Te24o3IHoniD8l6gra9ToAV30ib9kn03t9chQp9UGBP
	 f0Kaai8PX+Tcr2gYo/lWdtIWfbFmbmNP6YlWtEWGkySevQ87Ada6PnpkQ1cNUgR7Ulw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797423506;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=x8hU/lCX925ynMQumPhDUyeiCAWSlMz6B1lsNoVCR8Q=;
	b=kOUPxBEFRBvq7nh9+ikDd7jAoWYQWYZ6XWtWsxoJbG5dTatZS22+8nBxNrmtUoNjEwuI
	 IMIb15NPRPJKVtqrp5YmAE21PnGK16XwVsXN5Ch/Z9ickECKTD94yBUea4LHD+9TBdKbK
	 NbDRYK/ps9RMej1rXb5zunPjtwWX1kPK7vXB7bPYTM2KLG1jMvTQX2XHrsLx9m9rS54XB
	 h6aMP4W7fpuOC0PUnGOupfUeli5Ouo50WtfUTttynxdDKrmRjXksmkbnL4+2KcXpV0sLQ
	 w8hVPdBjT9BziHCTZTsSNg+2sus8inCaFogHRc/3B25TgU2k1Z0rfvvymZQnKSzE2kQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797423506;
	bh=x8hU/lCX925ynMQumPhDUyeiCAWSlMz6B1lsNoVCR8Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GM+B7kiXO38c1C6OeYMemVEnkazlP1OaWMEHkrPWhOZ89e3LFmwB07rjFfC55CGYT
	 jZXqDfYHH9TY6Ia0hOKHpyT3ZkDakowAYe2tN6dvYSoYIjmDxQJrur7TgbCYsUZuRX
	 BlCkFOqPQkT1ceEIjf27tAZd2llMc4DxuBicy03cHAeIrXRsr3d61Esax/zGqStxoY
	 loHUNS3+N6C41fZkL97OlKf8/LkLyUfqVzA6C0yotyIzdVrkb+ig+IlNiK1ofStWI7
	 WsqaJTt+6ltw4YKzyIEaw2qmGEBLWXCz7Gn8gL3oueomucT1bUHy+ksXic+Zm0P8TF
	 sCizzJhRCOWuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C4CB440C1B;
	Wed, 16 Dec 2026 12:18:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0B9C9372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F182540680
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J6ZaejHsd_vR for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:18:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2A1A3401CB
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=n7ns7QID; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=H95Biw/T
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2A1A3401CB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:23 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbLmN258930
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 x8hU/lCX925ynMQumPhDUyeiCAWSlMz6B1lsNoVCR8Q=; b=n7ns7QIDg2fU5G6M
 0mStvjhhvvIeEf2QSXTDLn7gkHmw6bCAEfZzhefwUu/65lXztlwEqCtgMWzJtD+w
 26X4IaUH2VHWe8yJ3/wheLWDF8llhrs7I+Z87kqJ/KwZL2rc7xhlp8FcqZBocGqL
 dDiwi3rnZNp3BehzxxxAA3NjXGc63QEBSfoK8PREr3fG+7/muPxKpYKSS7pKS3vx
 PXLyHR1o8S5fuYNU/g0EEEq0KkWL1OQGsDjt5nbkrBpCPQMf0J8KI5olSt4uW7uQ
 3jibKp6lBxcrIe1MJvPRVk8rtObpdWmQGuVnQI2eLxrKdZdATO6SimC3QbMNIN6d
 mVz5Nw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gnrf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:22 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b41333cb47so1956009a91.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797423501; x=1798028301;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x8hU/lCX925ynMQumPhDUyeiCAWSlMz6B1lsNoVCR8Q=;
 b=H95Biw/TM7GNZj4/SzVyCfhb8XRHU8fbmwoNtsqinJb15LaSAXAqBipq3G2BiyPX0D
 5Aizi7FmNXbYimzG35t08iSgSvLQcqzIt8/GfyS2cjbp21aMtVn6bjcSn79vUbO9ULhU
 ieeRg7Xkeb93EiAxSKU0H3dwmU7ZpDbtSd9NrdFSU1uduXCLEahn6AltKRahy5CqT9e+
 I/NTbUAI0c96REWsicqQtednhMMPjQxObMccMZ+u/jIxh/f6JhX438UJvmFlaHZUAfWk
 HQKLO6N00frTduCkX4fdepztfFCTgdnYD2INv+f2YxK8XJESELUFjRJcRtF+8PKjdhwR
 kKLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797423501; x=1798028301;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=x8hU/lCX925ynMQumPhDUyeiCAWSlMz6B1lsNoVCR8Q=;
 b=jHf8VS2w+qKtPoteaPnd3NwDQOz1y7zDVOPo3Mb2AZ1sYbnh3ltxWWAnQsGjwtzbm+
 YFBTFqsrSRkvaqj642WfLjxcbucEDuDN8qmRldQzRAHnpllzsQ/80qOp2saQ1YkMB7FP
 cjNnU0aKZt86BrsRfV/OvTEAfiXe/V2vnrMLtvbIU5aB97DEvGMD2zMqa3683uPsmWy7
 GWTUCqLDowNnDtejjoSS75+VnI/46XDgT6Rds10GpCZY0/t8gNuwuYkpYJg16mqwvK/h
 +KfroMqX1eOKBsg7MsA0hSIhm8ailvripU8/z6QjWggdLkYelJsNnBpXMeusEt2LUgcc
 IncQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEIKtQOHmYTPbipgyFYDvRerzEqzjVHlVilzLMdbMUsSPJXwtf50Uc13LIbjP6mY3TtoKWSx6I=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uErn02fcAn7GFXQAII44lpiB4NTcH/DwshxhQ0loiGH7yowzlar
 ZHEUv4FwQ59IiUiJMY1rAGpvjeXrOGkHwOTuMktkBjbzia4q8xX84c5aZ/K4b8UXWX1Tkijt6T3
 JcthIgdtY+khZ0Kcf3n9wmVizCxx3OvRAZWargev/j05Pg/IZ2OQrw6FlFtlMnNm2THGy3OI=
X-Gm-Gg: AZFdTZfflhiaMREGnhaGxeU0tFfjW43MkzEgdMnCjp/MNOIms3xZo3ghUFCAb6GnpLb
 dh93CNZb7o28CGODZI17i4yKEqtTI5ogXzavLAJYVZaQytiIjc4g/1PEGkb+pfA7rgZOxbWMW3Y
 BWgsNtQaMplzEKiKGEtugzd0SEcpxeW2hdOsH0ILxbpsvg+bXP0bYo0SdaEwn14mdybbXXGpyLM
 9c5VLpkXu5ulEqQCDduHXkTb3eNiqYOTrdyaDWniU1i5Jle8mUxcgVLIY+Zax0sWKcAiALjsrlN
 QBjNXKCn71AWmMXvF7t0N37GEhWnp9wDF34DK0lu7JxBb5TpFv+nnkRGgPexl9zDO92apojtlFj
 ytCkQF0HSzq5sCf7UTXVC7+ADn2xyAYL7bpVNsu7Upi37RODogn4PbLeULF54BEDP/9N0bFrdBe
 xre4IbIYJhJcz9/Dk+bdfJenDEPR3unfH6TEB2mYUqDc0QLdphR6yCsjNse9MldEhfz4+grAM7a
 O0LX4sPbeXf75E=
X-Received: by 2002:a17:90b:41:b0:3ab:3437:554f with SMTP id
 98e67ed59e1d1-3b94c9a5721mr1561339a91.29.1797423501125; 
 Wed, 16 Dec 2026 04:18:21 -0800 (PST)
X-Received: by 2002:a17:90b:41:b0:3ab:3437:554f with SMTP id
 98e67ed59e1d1-3b94c9a5721mr1561321a91.29.1797423500633; 
 Wed, 16 Dec 2026 04:18:20 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b957a58032sm1845012a91.14.2026.12.16.04.18.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:18:20 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:47:51 +0530
Subject: [PATCH v6 4/7] fastboot: block: Share the GPT and MBR flashing
 code
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fb_gpt-v6-4-d13d53e8806b@oss.qualcomm.com>
References: <20261216-fb_gpt-v6-0-d13d53e8806b@oss.qualcomm.com>
In-Reply-To: <20261216-fb_gpt-v6-0-d13d53e8806b@oss.qualcomm.com>
To: Guillaume La Roque <glaroque@baylibre.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 u-boot@lists.u-boot-project.org,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>,
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Julien Masson <jmasson@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Simon Glass <sjg@chromium.org>, Sam Day <me@samcday.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Francois Berder <fberder@outlook.fr>,
 Vitor Sato Eschholz <vsatoes@baylibre.com>,
 David Lechner <dlechner@baylibre.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797423470; l=4569;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=tdU2cC3KbBMcw4VDyTVcVtDDUbBVd7Croyn9HjTDhKc=;
 b=I/jQltgPig6XK5O8AfVb9pmWTTmgZSzMwPf70SkVVqt7YSk/moT2lYkb37eFCJuGiaFlPt7fQ
 WYY7SaEMK7XDnOcYfcy5VP1o8ddB0ttSFlgr0ej+yBCa3wb7EIZKF4O
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-ORIG-GUID: Qs9IDNBGR-49Dtrnvcpbh1muOyCOJzK5
X-Proofpoint-GUID: Qs9IDNBGR-49Dtrnvcpbh1muOyCOJzK5
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22818e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8
 a=qX4otdTdsYy3sYxKiHsA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX+8hAdgXMkn4K
 sBZx8MEnyPrlPjPD82H5dULxQ46+/YUDeWH7vuzhvZCOJBkyQmN485JKjlvgrXHmDELRxo7Q1cN
 4S1yU+t38efbqFECCNBWVYb6BaEiJRY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX8AiWC07Wdx26
 QFTC1rNIFU5hOoG2JFfgGA3YNuIMRa7VEmyNkfr2dPX1clzGMU1SUQWXWoqR+hINENvUumcYnuO
 cuff5YXVKE80a8RIZo2LoIPokqKdYdeZhb6U34tlx2jzixqpQTaw4D1L4FYRDNaQKY5Fs0VjCL9
 VBAyP8S8LfBuAbyF4r3nS3QJRxWlaWFav3kk8tTY3pLmLfXzJEMDQvNqtSfaIQG7HqtlFejtrmq
 hMKAmwQ25kWfSXrzrXtN3Ssis7Ph0abKOhBS9qIgZ2aWeh7Cpe3hc5Zf5IsjJcKpxx5AAFAFgwr
 g6MdoszZAsHe6TIpIivV1Fh0grLh1lyBgOrC363HKGkhFbpZ7hdpIAw7aJeCgjHvU952zvWxPpG
 S3RmVWgEdfNbLhEcpAiunj+Mjdrkf70oPHBZhLeygJdVVF2KLjOXE9+kHs1sqtrE1jjduxmVY4y
 a5kl2tfaDwJ4kGUXVBw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160048
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fastboot_block_flash_gpt() and fastboot_block_flash_mbr() only differ
in how the image is checked and written. Move the rest into
fb_block_flash_part_table() and pass it the validate and write
functions.

The messages are built from the table type, which changes some of
them:
- "updating MBR, Primary and Backup GPT(s)" and "updating MBR" become
  "updating GPT on device <n>" and "updating MBR on device <n>". The
  device number matters once the block backend can select the device.
- The response for a failed write becomes "writing GPT failed" or
  "writing MBR failed" instead of "writing GPT partitions failed" or
  "writing MBR partition failed". The console message changes the same
  way.

The "invalid GPT partition" and "invalid MBR partition" responses are
unchanged.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v4:
- New patch, split out of the previous one
---
 drivers/fastboot/fb_block.c | 72 +++++++++++++++++++++++++++++----------------
 1 file changed, 46 insertions(+), 26 deletions(-)

diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
index 1131065fbaa..b9fbb81736d 100644
--- a/drivers/fastboot/fb_block.c
+++ b/drivers/fastboot/fb_block.c
@@ -320,47 +320,67 @@ void fastboot_block_write_sparse_image(struct blk_desc *dev_desc, struct disk_pa
 		fastboot_okay(NULL, response);
 }
 
-#if CONFIG_IS_ENABLED(EFI_PARTITION)
-void fastboot_block_flash_gpt(struct blk_desc *dev_desc, void *buffer,
-			      char *response)
+#if CONFIG_IS_ENABLED(EFI_PARTITION) || CONFIG_IS_ENABLED(DOS_PARTITION)
+/**
+ * fb_block_flash_part_table() - Validate and write a partition table
+ *
+ * @dev_desc: Block device to write to
+ * @type: Partition table type, used in messages
+ * @validate: Checks that @buffer holds a valid partition table
+ * @write: Writes the partition table in @buffer to @dev_desc
+ * @buffer: Downloaded partition table image
+ * @response: Pointer to fastboot response buffer
+ */
+static void fb_block_flash_part_table(struct blk_desc *dev_desc,
+				      const char *type,
+				      int (*validate)(struct blk_desc *, void *),
+				      int (*write)(struct blk_desc *, void *),
+				      void *buffer, char *response)
 {
-	printf("%s: updating MBR, Primary and Backup GPT(s)\n", __func__);
-	if (is_valid_gpt_buf(dev_desc, buffer)) {
-		printf("%s: invalid GPT - refusing to write to flash\n",
-		       __func__);
-		fastboot_fail("invalid GPT partition", response);
+	printf("%s: updating %s on device %d\n", __func__, type,
+	       dev_desc->devnum);
+
+	if (validate(dev_desc, buffer)) {
+		printf("%s: invalid %s - refusing to write to flash\n",
+		       __func__, type);
+		fastboot_response("FAIL", response, "invalid %s partition",
+				  type);
 		return;
 	}
-	if (write_mbr_and_gpt_partitions(dev_desc, buffer)) {
-		printf("%s: writing GPT partitions failed\n", __func__);
-		fastboot_fail("writing GPT partitions failed", response);
+
+	if (write(dev_desc, buffer)) {
+		printf("%s: writing %s failed\n", __func__, type);
+		fastboot_response("FAIL", response, "writing %s failed", type);
 		return;
 	}
+
 	part_init(dev_desc);
 	printf("........ success\n");
 	fastboot_okay(NULL, response);
 }
 #endif
 
+#if CONFIG_IS_ENABLED(EFI_PARTITION)
+void fastboot_block_flash_gpt(struct blk_desc *dev_desc, void *buffer,
+			      char *response)
+{
+	fb_block_flash_part_table(dev_desc, "GPT", is_valid_gpt_buf,
+				  write_mbr_and_gpt_partitions, buffer,
+				  response);
+}
+#endif
+
 #if CONFIG_IS_ENABLED(DOS_PARTITION)
+static int fb_block_valid_mbr(struct blk_desc *dev_desc, void *buffer)
+{
+	return is_valid_dos_buf(buffer);
+}
+
 void fastboot_block_flash_mbr(struct blk_desc *dev_desc, void *buffer,
 			      char *response)
 {
-	printf("%s: updating MBR\n", __func__);
-	if (is_valid_dos_buf(buffer)) {
-		printf("%s: invalid MBR - refusing to write to flash\n",
-		       __func__);
-		fastboot_fail("invalid MBR partition", response);
-		return;
-	}
-	if (write_mbr_sector(dev_desc, buffer)) {
-		printf("%s: writing MBR partition failed\n", __func__);
-		fastboot_fail("writing MBR partition failed", response);
-		return;
-	}
-	part_init(dev_desc);
-	printf("........ success\n");
-	fastboot_okay(NULL, response);
+	fb_block_flash_part_table(dev_desc, "MBR", fb_block_valid_mbr,
+				  write_mbr_sector, buffer, response);
 }
 #endif
 

-- 
2.34.1

