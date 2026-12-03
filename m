Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE55D606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 06:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JBIxMmuv;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZUkdxyRZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXp3WrXB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9606340A50;
	Thu,  3 Dec 2026 06:24:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UURu3FlHpT-O; Thu,  3 Dec 2026 06:24:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EBBE740A51
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796279040;
	b=SUOBElYD2ysKz/rRBe7DohQJpRW9VI73pPkxHdvPJ0OAU8j3jEQaLMssWgydmUHj05+C
	 dvasZnILQwVZQbPxi4LlBs+4TGG2V+KpG9pOL/44nNGSiw5JnwprQUHfHJtAmHJansuiO
	 dQq0JatpWba/ZGJREGD/QDy0464uF7dF43T6lvzD+SkBWa6gcG71NMkBAFKPy/Xb66q/J
	 PMoM2gLHVBjG5FEQVpj+F/UzYnW7yhX1ZG/9z4wGMIO6F3WS+NtOZTTJik1jCcZLdh6jo
	 wbsDfqmP25vT8wUV0LHmk9ZVJz/AfNmTtlgNk0l+1rRIoIw9bmdmicEbzALxVrxRNSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796279040;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=L6V//NrSYbH+oykVu1VGNlEx/QNr0ifGxjTOaQSZ7ew=;
	b=Ztqz2gScSMfC4kw+hgTBFUEDVt31dbY4WkSL+JrqoWmtjJlmgF6M7olicw0jHT7K00uv
	 GC5yARsBXeJI/IYTGgWhHPvdM7Gl8xnKAHrFOjwC96PBk6F/6cfFdpqz8iw1BiPKb4k+S
	 5sn+1jJ0AL44/nxOBNTDl7lI/KOJwKtm90OR3PGMEM9rb/Qb4fo4joBNZGKuWXUl3AFLZ
	 OjEqy6VmpMx5BLdri/N3oZu/iihGxBAmqLcwjxgtzi6SmfqqfhNNavqmYyoOliDoEiiIT
	 WGNfbmN+THLHYYp6P99czK0oc5BtLVTSnfGh98JMUXpa+YnPp9jD2pebuAgAQU3QnwA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796279040;
	bh=L6V//NrSYbH+oykVu1VGNlEx/QNr0ifGxjTOaQSZ7ew=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JBIxMmuvE1V6GjQvJKzkoOLnLZ/kb6tjBZk3Xm+wJSIGGADbfH3UotfxavTEwMszQ
	 HRTeLdDzR9d/J2nHszaFJ5Kabx/aCaQieJoF/DF702M2EtZC01sVxLE/Md7u6FsmgG
	 JRsQl+1Gnh471O5fETpGUgCC3O7OPoD3lJuKUeOKvryhLTbKpT66T3smyTQhu+8WID
	 /0bTIgME0c/BHZh6tNv7og8wevZ4CMpOqyPzFB9B8DvglvTFf0cpkYljKv8WMs3WeM
	 ax+ZjWWHH4e7BYqksX/qkv71hZbDPZcpN9w60kVWz8JI4BUPqFqmtWSlBQM/zUMc0h
	 u4m8HmX21C71w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EBBE740A51;
	Thu,  3 Dec 2026 06:23:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 358E3158
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 06:23:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2EA1761C70
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 06:23:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GDNSkKrtI3ZO for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 06:23:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 62BA161AC7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=tyler.baker@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=ZUkdxyRZ; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=PXp3WrXB
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 62BA161AC7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 06:23:55 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B354Y0n2611563
 for <u-boot@lists.u-boot-project.org>; Thu, 3 Dec 2026 06:23:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 L6V//NrSYbH+oykVu1VGNlEx/QNr0ifGxjTOaQSZ7ew=; b=ZUkdxyRZa/4+July
 KUdZC7mD+KloPlVtwyUZ4zKFAlR0n9tchqx6q4G1iKeOlyQYlFIveizAF9rd3Ghg
 O/uEsabUehUlQ3r89DMg4OiBEJw5MABr5iJhqG0UBP+6Z84LBkOL8agviUQzP9T3
 nI7PBf+bSv/2/3zU3NITLMsCQ11dCisetGRE8o49cqaT4/LWZAflmU7ycw72R7pR
 qVDnCOJ8V1on4QR+rkp4SabZrnBpee2pSrhT7PnmsRMsxBp/VVCl4VlR/+PXq1MR
 jHW0Cf5QJcCD6LAS/22wKc+pufudTfc3hV38FarcbyBw6eBNNXF6qp+PX5gnZdhG
 +32puQ==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y78a2e-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 06:23:53 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id
 956f58d0204a3-67dcb5f084cso26257506d50.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 22:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796279033; x=1796883833;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L6V//NrSYbH+oykVu1VGNlEx/QNr0ifGxjTOaQSZ7ew=;
 b=PXp3WrXBm++uE43g3Q+v3kkmtwJBbbv4E2YHzfGZZLqGaUhUdZFmhUPFJrAZhGbgyE
 OBDRVPAPRMwMoStjxcTDcIfpTldDAcsALLJVa/qwapWcC6ZFh/xnMFa0T+U6R4pkdoL7
 K8TdnH39oZFRt9jLBDRuXKmPiSmtFldgv3daHPjpfwSFC9vDh6UOuIBUq+18wQ1AGRpw
 0mCLaK5V9HKbkY0lNm5ASxa/nrWssaWqtrZr/DbKhexSnvX/147EBQYn79IR6OGFJ8Lu
 iwQFOWOhoIlKLWGEWNYZ94WbPLOTi8g+BVBWH5g9SFVt/BwU4N6a7gsNarkLN3QZqAYC
 IwMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796279033; x=1796883833;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=L6V//NrSYbH+oykVu1VGNlEx/QNr0ifGxjTOaQSZ7ew=;
 b=hekPmHiutjepP4+ptNxRN78horqChR3r/VEvKD3i4VeTbqAJz/iGPDdT1CE9OykuIr
 q7q8AoyYuP6UjWyWZLeZWyQIkSFLMLelD/YhPfzn2ne/ENjFYgFEHtisMhtO7cyx7la4
 5s/8yYXeVMYGkBTteHeiB4QZr8zuPtX6f7JFgajKd0oIbJNmyPvjBSMBCuLJcLio+3Sk
 dBl/0szkqCz+hGD1h82H6QnqgPJKIEaAlusL08MVaiDGZkH3lPqfIfGyM9ZEZKo3AXcY
 0Y1qmlIYx35HTHk1A+UReqfkEXqRjiTKqUSnxa+cPtKwt7ARfIu0YkcKbEgr6+DlUx7N
 QFzA==
X-Forwarded-Encrypted: i=1;
 AL+hErG1LU/Gu0kjAbxFX6vGr+ijmDGBkx7G62LtHdYUDg3JZ9W+SeLZQIwIvBsqxlQVjhaQGS+UU8I=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/EveAzU1tfLiijnqaFFduaWqvntLtYYd0X14GZ0twATgMt3dvn
 4tqlS8O4BoBzvNKn1uRkwFrxluMzYtoPjiVbwhdUy/BwfOrCRQ3BAJcESmm7vmwrzEmY50fgkDH
 6RK4+NrqbDqXsrM8OsCukoCGwv+5HvpU3eT6ZiPQODMndyuBOn1VWB5baDnk7KHu26hTnOZk=
X-Gm-Gg: AZFdTZfK2pzLyACiHNqHNCzdsr0q/n+h2PJdXVyJUpSY2zCYad60ZMMpIctj5dNIfqL
 VMQkjMopnIGVXn4DGIt9hR5bjdTQLCjIFB4/LSuD/yvhgE0DO7ETYmou34unQI99Z6sLPLre2bD
 lDgvjkl/IB21gGW0cH8XJqK6rvC0xnTQOAlIE5DhH4jaDUxUs37TSwl5Txep+SoJNO5carAmBew
 3dJjCMaIy+sMnHbwdTDf5cVABmQOa8dg9Izlxb+8Oqzq6YYFDqHFR/lL6o1wjP+3tgSpzdgIJ8Z
 bPq9Ci3gBQC4tMYD98wGiLDGWWDZrr08lntXJCZNzMH03QNBnyMI010FA+57JkDnua48Rh2WBA6
 12cv3Zr6Nkh7ekEEdvWZ/FN9FSfufkBpRvAHfF/0rJpFGlKIjOGaGiFiMJFqdX6DrknWWgAjCZK
 Yp0B014yNFBNn8g4wyBXyMvyjlKwrIM3n6I5YApqiX2Mep
X-Received: by 2002:a05:690e:168e:b0:677:c761:6061 with SMTP id
 956f58d0204a3-67df42b5aa0mr16403575d50.16.1796279033506; 
 Wed, 02 Dec 2026 22:23:53 -0800 (PST)
X-Received: by 2002:a05:690e:168e:b0:677:c761:6061 with SMTP id
 956f58d0204a3-67df42b5aa0mr16403567d50.16.1796279033169; 
 Wed, 02 Dec 2026 22:23:53 -0800 (PST)
Received: from x2e.localdomain
 (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67df3378f59sm18391790d50.14.2026.12.02.22.23.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 22:23:52 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 01:23:50 -0500
Subject: [PATCH v3 1/3] board: qualcomm: tfa-optee: enable the OP-TEE library
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-monaco-ventuno-q-v3-1-a244055e5e5d@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNSBTYWx0ZWRfX/ZT9Z+RNg4LG
 2XjnqyAp77/vLIFHg9j9QrHHSyysAPXEJ7zgjyZWnAxU7tu4lKa8pmHFKthDPyWGeRiz4CfkZS7
 LeSrQZLKQDDfwQtve9Ag/Nt3wPnPc6IhWPuZKzKwzcBwmPGEZs+cEsYKEEQgfsVNV9YqOTRzcN3
 bDAbBkXW8423i8wtZnlm+42AjHQY/wVM+KYzW22xupeyPS3S04Si2fJZWDCybs726J84FLo+SF5
 WeYGNFUMFIlQwOhjK1siia8Um94WUTI6iW72wb0sMwRqAtBS7qlcvH5/1Gubggi5g1hcLKMx2dK
 4svGtMamstc3T9DZJViThjTBlfM1DYgqHGvs60qtIin8kTLnNE1Q61HhOGNt2VzT4YaGMiK3jQ6
 qCn8jt6vmGezFmC1BNIj3+KlbZpwZPGo9qyqfHDzXn9+lFRi38A0WMswuIPqhhpfCb4OHKO7oU0
 L/PdMQPsvx4wgV1RF6Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNSBTYWx0ZWRfXwa0iTwd96ov9
 R9ZakV67AIWeePocj7zVRoon4oz/QyLBeN427RTKg/LVo1KmH+b6NRxMAd3voH+5PVxX0oLN7d/
 HuaxoRk3dHIbIpunwls/8MhyUdsof2k=
X-Proofpoint-ORIG-GUID: Gt3GlooO0zSsuFBdsmspwTX6bf1tkbOu
X-Proofpoint-GUID: Gt3GlooO0zSsuFBdsmspwTX6bf1tkbOu
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b110afa cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=3L2KFhXXw9_qKeuUn9sA:9 a=QEXdDO2ut3YA:10
 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

OPTEE_LIB defaults to y when OPTEE is set, but that default never
applies here: qcom_defconfig leaves OPTEE off, so its .config records
"# CONFIG_OPTEE_LIB is not set", and merging tfa-optee.config on top
turns OPTEE on while the explicit "not set" survives. Without
OPTEE_LIB, optee_copy_fdt_nodes is a stub, the /firmware/optee node
never reaches the OS device tree and Linux does not bind its OP-TEE
driver.

Enable OPTEE_LIB in the fragment, next to OPTEE. An imply or default
in Kconfig would be overridden the same way.

Fixes: 8459d9c3b415 ("board/qualcomm: Introduce TF-A and OP-TEE config fragment")
Reviewed-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
 board/qualcomm/tfa-optee.config | 1 +
 1 file changed, 1 insertion(+)

diff --git a/board/qualcomm/tfa-optee.config b/board/qualcomm/tfa-optee.config
index 1e8364c114f..f632dab0677 100644
--- a/board/qualcomm/tfa-optee.config
+++ b/board/qualcomm/tfa-optee.config
@@ -2,3 +2,4 @@
 # source TrustZone stack on Qcom platforms
 CONFIG_TEE=y
 CONFIG_OPTEE=y
+CONFIG_OPTEE_LIB=y

-- 
2.47.3

