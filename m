Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A419C606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fmrPgTxk;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y8KTxVCi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f5da2Ewl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 791B480F8C;
	Tue, 15 Dec 2026 13:19:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d2jBGLW3evnq; Tue, 15 Dec 2026 13:19:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CCC9180F89
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340763;
	b=Wl4KG/FS+iNkPcyub9PmZNqNDbv/ZA31eXfnPjMei55lYzNOeFY/5PIs26K8CGNyr2eD
	 SFmoPa3U4v+FGzS2OyJ5Zdzn72yFJcYHnA9muhARNBbZV1mlATBnwy+hN1LJR+2j2diq6
	 MT0SJUaQ6ROc26Zr7ghUKS8S16qaRNagod0nSC1IIyqBbSOcwDIu8vqzOpvQVh7sjswSk
	 CcCbEtQ8L0jDnfJz9VmO4pu+zKx+62AV0TuXXuMqGjgbUe6OUhjsBIdqoBIg5RJi4/hnt
	 IUJlTXtVBXglbTx5QaGzik/DoH3IBOixXsbOZ4N4zZXGx+yNeG2xSnAyiC48qExgdOg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340763;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vS9+vLNPcMPFlST1+W8exWgXpyNY1bLhVcFurIqpgbo=;
	b=khfS5ZxXAkFjQRKOyDeJOhzLayxWpCDD3Ths5W3TSCPO1hHvgDTM3vbiGgIGTuo8WcRf
	 VrRTDtoNPsbjh27nmtubh/dWST3/fslKwmLpTjOXT59w8QQJSMbGaxTYdmo8FeDKFpcPz
	 AbrV2m4c+DCWUx2S/954L/OHMSl8QmAKfZvZJn6YIKjHLNZ7a3DGtnNwKeVoPwwrh66JG
	 DbirWchi7Jtp6OvLen9Y6M7WKw2HK5I9S0+5u20FBn3rYvXpbdXtkfRhL3kpSuBPD7/qW
	 r8iHmH7T1WrBKoH9FM/+ME4NZ6ZkMNU570PJjX64dsLRn+a/xgfo6sN3r0jnYbrAACQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340763;
	bh=vS9+vLNPcMPFlST1+W8exWgXpyNY1bLhVcFurIqpgbo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fmrPgTxknpiAX4y9g2rI8Ruv2oFeDXkFl5Ox+jzAnQ78Uq5lL+4UeU6gOONwL3otQ
	 PLHTR8uRDPEy0+vXHtMZwVSX6VelfrezYc72ijoaefq2I7j3Pqf/NSoHUT2dOK5kp+
	 GTvVFlNOa0f0ttzIn2qyRYx1WlVv4o14quxQDi3uR4rvl6KRsk4cccECgk3FjDWV8z
	 HT+bYlDL5IZHw46hzDY5Mn95BaTBjOVRepZ2EvOkvdXjPtG1agTIJ7WKP5vw0BShHb
	 0et6pljP3DWqnqRjxHM/sOuRchV2/JZvkvBbilnROTY7zYcEphKEEJrzspwMjRTxT7
	 GnNcH0QnAGP5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CCC9180F89;
	Tue, 15 Dec 2026 13:19:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4DE231A6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:23:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3F9B24048D
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:23:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7-Q8cpTwn_lm for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 06:23:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 82EFC402F8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y8KTxVCi; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=f5da2Ewl
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 82EFC402F8
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:23:09 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3G8q74125748
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:23:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 vS9+vLNPcMPFlST1+W8exWgXpyNY1bLhVcFurIqpgbo=; b=Y8KTxVCiGX9D1SlQ
 wTH8QJ/Dr4gbSsWqtpiXHhJf/qVU+DHLHKx4nRVwUeBNIItG8GSVUVX3g6wili3m
 RdQdfpDGbx/GTBXlhsLgmh74FDMFKPsEJBhB/anAq+U0N6Z0qRd/rn1e+/UoQfZL
 F8CxG8S+Ul0H39q5muse4CNEnklwPY0oTlKWA8hV1ivA45rZtyB3OYsbU35+rP8P
 syieUgwSxsp5dW+sSAN+VDQIbnEKRsCo4MXk3RFU3b2QmvyCEDNAUvWD6exgJWU4
 8vEhUIo/a3AauYwibDUHasWIKcBJQfmHZGe7FY4q4HbGCbnNVyjoeEALhF6SM3Uq
 MqaFPw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1476-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:23:08 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8e2f375c58cso362231b3a.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 22:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797315788; x=1797920588;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vS9+vLNPcMPFlST1+W8exWgXpyNY1bLhVcFurIqpgbo=;
 b=f5da2EwlUylZcdvPg5XYiqIf1Uar5h8pynBi3GHQbJq0FWFUx4wHipoBHhi2y410OQ
 Q1K1+hQ4RsAyNBgB8NcaxQFduYM5JFwAx0rYi2z+DGjU/P+rQIqlMTEuFEvacWvuMERb
 MYz0zPrjsge/wzFghRAC/Tjh4eOBDkmuYoD/Yn2qGvQSqv5hKOGhySVvFLAlS3RknAvh
 M/nvTdoKsDwo4rmGyNcW7vbQoM2WVSNB2Tz1S1pb5JMXNZC0Wfcs5lLeqslAhvZDswqy
 qDFctTBTYZzZ6aOOfUFV1EiA7MdbKmE8SXWSGm/HCoEv9BXrFHu4PPQsaqMub5C9VH+b
 90KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797315788; x=1797920588;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vS9+vLNPcMPFlST1+W8exWgXpyNY1bLhVcFurIqpgbo=;
 b=Hl+OXs71GHL/c9NKgAnlh3oy7le+PkePenKPYAS7Y+jTanvemiWj3V4SnfEPcmXixh
 Fl5RDIi/Y6+BAROtMMK9SUknsPMFT9boFgjr/OrwMLZ67Lf3JATvX0VNVAZSDp8As+bX
 Ymnsg4h251VmNTaVPqTNlGJccmM54Lb+/RkotzA0Kg0ZVE1lKCyo9js6ibQHvMlw+mXs
 wguGnnP5IHuQCSf+wRbbQPhio/hpytpz70MC5RBSAnCMJ2ix75TCnZu/TlwPX7ZPWiND
 RovYdp9bujoQK/aco73uppAJYDZVUR+a7oRgU4S8BBoBrAXcDv57Eda2ZdsAg5hSQH72
 7stQ==
X-Gm-Message-State: AB4q+uEi7/FQiTIjX1T6lzbkppvPEQsEViiDhWAB9FMQ6ehEs0uhU6wU
 jDsRDC/VHPR9RQmytAyQMZCTSNIb4U4CeWLp5aOd+GqpQJw1wWM8GV+So3cviLcjXJ0viCmoCM6
 BrOvqlVinUHOjvdcQ5HoO1ZvtIo2SV8F0OHmdsK8OICtBm3N0mgJHH36cP4bJCuGowuUUlto=
X-Gm-Gg: AZFdTZciE/W2eqYmR6i+sR7zLGJV4rEq5oLCr7PagpNw/asjH1ikWFSTFjxK5ZY+JFw
 ujhv7xHnAEy+yvGsV0WAjmPRFx68nAAopaLSi1lsYzrVDGSH/93bf87Uw4ihv4Ruw7aclkfZUpn
 688FoWE2R4QRafhjADxrv0j545wEWb37/BY7FIrGIwDdskBB4zj6vns1KOowh/Iyz9/9uzdRHVc
 3tQMHaKgWLZwJoVON0mp13Q4yDBKzjZML5NmLJmnEs2EEJX/Gmg++bF2fMYU56hJvRKvBpw4t8U
 p1IlTb4o+XKOabZmJI8pTufR8zu//sxQIqe1FdnbotKY8cbtHcqqMxUxEuS+u9eZP8sPPDz71RE
 M6GJ9LXSPYFz20jqitiaLWmJ0FoQ8TNd8D9lrAqyGFdxTpvDPdGYxvtW3BXWFrwuhwCnYVYNqXr
 tfT3j3mgC7eECdQqWGeCMHxs26rcBu6PMGVuajRsA60jGjnxqtissm+VGZBRR+U/tscJeycyN9b
 Bnx
X-Received: by 2002:a05:6a00:3cd2:b0:8e1:b5e7:a959 with SMTP id
 d2e1a72fcca58-8ef4ed3f72dmr919315b3a.25.1797315787918; 
 Mon, 14 Dec 2026 22:23:07 -0800 (PST)
X-Received: by 2002:a05:6a00:3cd2:b0:8e1:b5e7:a959 with SMTP id
 d2e1a72fcca58-8ef4ed3f72dmr919283b3a.25.1797315787332; 
 Mon, 14 Dec 2026 22:23:07 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef799f8337sm844034b3a.21.2026.12.14.22.22.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 22:23:07 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:52:13 +0530
Subject: [PATCH v6 4/6] spl: ufs: add Kconfig choice for U-Boot location method
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-spl_ufs-v6-4-4059f4af7bfc@oss.qualcomm.com>
References: <20261215-spl_ufs-v6-0-4059f4af7bfc@oss.qualcomm.com>
In-Reply-To: <20261215-spl_ufs-v6-0-4059f4af7bfc@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>,
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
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
 Daniel Golle <daniel@makrotopia.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Martin Herren <sputnik@on-the-web.ch>,
 Julien Masson <jmasson@baylibre.com>,
 =?utf-8?q?J=C3=B6rg_Sommer?= <joerg@jo-so.de>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Denis Mukhin <dmukhin@ford.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315740; l=3704;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=QP1ds3Ff+52ap/90l15ZpzCw74LR1QQuTQPBPX5uZZA=;
 b=wUwm5cN531wXu+NKj1frjmzfYjcvcDs29Gu/bWglZ4ZBbeFCzMQZSg2mGw26V3qsHVWjhi43y
 A7dp99gqNk1DvB/OG6ncKD1gtJws1ukgJv5XnCtteJFKEWqik2UYToC
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20dccc cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=0MC_39LZJF0Zaw0hVAIA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: Y8Bd8tpJz6RiiXNCDPYWXlm3BmEEvdND
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX9NwWT7mYIG5a
 zYjBdBVAM30wttoWWzqk7OMplbODClygECAnElpXMCO0gr3kAHzAhWH9FE6jLRdw9lW3S25T2Yi
 ujAeBtUd+SSugKCjykHH6k9cal4qSxGnivZ8450RSDOlJ5LC97H7C/Lf4aYdp1qHH6+60VVX/i+
 XjZfTVVEw47ha0ge9d0iGDrfDH9D2cCwLlPW/38Uhb3SCjGMPwAlm0i18zzqOyUeFSOeaIwzwhI
 3tnzJcaLMYu6RXwzBkMuIXAybKYpUmWItTD2UVbH84L/u2S+NFGeLDMJ+sEqHvPhtXNOt8bZUqQ
 K9jAyH78tn2ojpsJ5TSMQFPXiWX2cSkbvrJk3Zx/VuZN9l5B+PD5n8HF5OS4Q0BVJSLxNMYu8pw
 5jTNCpCCRhbDzv01CnR+Cf/+LgYaFfuo4Ht7BPdrl6K2A5dt+seW2lY3I56I3Td4KO/HHBnFFYM
 6uR8+ZO7pZn5sAQWT6A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfXzQu9BfZ7RXH8
 lUQX/WxW+UiMDwx11nuN9X6SIqMbvxzh4cyIavni42Be9tN+67pyODUB7P3L085TStgU4Veg4kt
 M6qfhYVaMVqxh7ZQMrXB2yX66OphZoM=
X-Proofpoint-ORIG-GUID: Y8Bd8tpJz6RiiXNCDPYWXlm3BmEEvdND
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150025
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the single SPL_UFS_RAW_U_BOOT_SECTOR config with a Kconfig
choice that lets the user select how U-Boot is located on the UFS
LUN: by absolute sector offset, by partition number or by partition
name.

The sector-based path (SPL_UFS_RAW_U_BOOT_USE_SECTOR) retains the
existing SPL_UFS_RAW_U_BOOT_SECTOR option with an explicit default
of 0x0.

SPL_UFS_RAW_U_BOOT_USE_PARTITION takes the partition number from
SPL_UFS_RAW_U_BOOT_PARTITION, and SPL_UFS_RAW_U_BOOT_USE_PARTITION_NAME
takes the partition name from SPL_UFS_RAW_U_BOOT_PARTITION_NAME. Only
one of the three methods is used, there is no fallback between them.
Both partition methods select SPL_LIBDISK_SUPPORT.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v6:
- Split the partition option into separate number and name choices,
  with no fallback from one to the other
- Rename SPL_UFS_RAW_U_BOOT_PARTITION_NUM to
  SPL_UFS_RAW_U_BOOT_PARTITION
- Drop Neil's Reviewed-by as the Kconfig layout changed

Changes in v4:
- No changes

Changes in v3:
- No changes

Changes in v2:
- Introduce SPL_UFS_RAW_U_BOOT_USE_SECTOR to clearly select between
  sector based or partition based lookup
---
 common/spl/Kconfig | 49 ++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 46 insertions(+), 3 deletions(-)

diff --git a/common/spl/Kconfig b/common/spl/Kconfig
index c837f831212..279ba237da3 100644
--- a/common/spl/Kconfig
+++ b/common/spl/Kconfig
@@ -1660,13 +1660,56 @@ config SPL_UFS_RAW_U_BOOT_DEVNUM
 	  SCSI device number, which might differ from the UFS LUN if you have
 	  multiple SCSI devices attached and recognized by the SPL.
 
-config SPL_UFS_RAW_U_BOOT_SECTOR
-	hex "Address on the UFS to load U-Boot from"
+choice
+	prompt "Method for locating U-Boot on UFS"
 	depends on SPL_UFS
+	default SPL_UFS_RAW_U_BOOT_USE_SECTOR
+
+config SPL_UFS_RAW_U_BOOT_USE_SECTOR
+	bool "UFS raw mode: by sector"
+	help
+	  Use absolute sector number for specifying U-Boot location on UFS LUN.
+	  When selected, SPL_UFS_RAW_U_BOOT_SECTOR specifies the sector offset.
+
+config SPL_UFS_RAW_U_BOOT_USE_PARTITION
+	bool "UFS raw mode: by partition number"
+	select SPL_LIBDISK_SUPPORT
+	help
+	  Use a partition number for specifying U-Boot location on UFS LUN.
+	  When selected, SPL_UFS_RAW_U_BOOT_PARTITION specifies the partition.
+
+config SPL_UFS_RAW_U_BOOT_USE_PARTITION_NAME
+	bool "UFS raw mode: by partition name"
+	select SPL_LIBDISK_SUPPORT
+	help
+	  Use a partition name for specifying U-Boot location on UFS LUN.
+	  When selected, SPL_UFS_RAW_U_BOOT_PARTITION_NAME specifies the name.
+
+endchoice
+
+config SPL_UFS_RAW_U_BOOT_SECTOR
+	hex "Sector offset to load U-Boot from in UFS raw mode"
+	depends on SPL_UFS_RAW_U_BOOT_USE_SECTOR
 	default 0x800 if ARCH_ROCKCHIP
+	default 0x0
 	help
-	  Address on the block device to load U-Boot from.
+	  Absolute sector offset on the UFS LUN to load U-Boot from.
 	  Units: UFS sectors (1 sector = 4096 bytes).
+	  Note: Setting this to 0x0 will load from the start of the LUN.
+
+config SPL_UFS_RAW_U_BOOT_PARTITION
+	int "Partition number to load U-Boot from in UFS raw mode"
+	depends on SPL_UFS_RAW_U_BOOT_USE_PARTITION
+	default 1
+	help
+	  Partition number on the UFS LUN to load U-Boot from.
+
+config SPL_UFS_RAW_U_BOOT_PARTITION_NAME
+	string "Partition name to load U-Boot from in UFS raw mode"
+	depends on SPL_UFS_RAW_U_BOOT_USE_PARTITION_NAME
+	help
+	  Name of the partition on the UFS LUN to load U-Boot from.
+	  Example: "boot", "uefi", "dtb_a"
 
 config SPL_WATCHDOG
 	bool "Support watchdog drivers"

-- 
2.34.1

