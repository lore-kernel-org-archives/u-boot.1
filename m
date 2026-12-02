Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C050606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 13:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HqMJchlL;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pzAFsn86;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZD663mSc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 38DE981011;
	Wed,  2 Dec 2026 13:30:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p7YkCYyXA97j; Wed,  2 Dec 2026 13:30:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 538CE80FC6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218223;
	b=p3v7yVy7tyKOLEbPD4RlkZF+7zuRTJdbjYcHO4BhOW0ODKyqd7KI2KCkVf9nFUn3aHgT
	 y9k86+WzjTItcG65XhyUlloVSpFFCNWxP+BH8Dlb2ww5NueaLS2l+tPi9MYgNtJB9BDvQ
	 RXOhaX6akLJc8LXB2Qn+vTfWQ5dMZK5u8+rqnc70B4GoVwASho7CV9E4OZlKHrL2KNOEt
	 DUxpFWIhPDWZSmOGjgM9CHMbNxgnSIIugNF4uSeiaMFaUURCPnJuwkWDZqSbFToCARDlm
	 slUdfHm9SK6wfj6ROm2C5Dw6uFG3jqxtguuKO2COoCEOg23y38BR8PRN2cW3NN7grAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218223;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9OBUm+yY7JcAVHNq2RKguBn/jKaj4qsVBEOkR3AA2z8=;
	b=NL8qWrFdztQNj/Nr/JxzlV2bU/WL9d7bjQ5U2pOXE1zWR5VYtjtIrPhBMSUvg5k9R2Mw
	 RztRhQF9ulW85ETRlyrecW1Y1gy/RC9sd+biTDtbQqtY08/lfAJqb9jJ+3yUp4hW2Ubqo
	 xQwNadQKFe4PpW+/8RoofrMb0cAAUxmrvV7ErlNJRX9zDr3Nbw+ocQxg6SU3ExbL8WsCu
	 D3ON0qIqw1yeOb7lQGQ4wLarn0oNLMXB9qEsXY/ie4hoCY9bZ1EMa57Ao7WOQ/tS1zB/M
	 lvZbjiAnygXUOvV66PeFM+5PEF1HPN/zI1KXFmvJib8hRJvC8MZxHMG2v0uJD/ySkew==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796218223;
	bh=9OBUm+yY7JcAVHNq2RKguBn/jKaj4qsVBEOkR3AA2z8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HqMJchlLkucrQ7D8u4Z3nkL57/Dm0hsA0rKPGlY0nKM1AcAmfvR5NB2tEP1GEz09r
	 lrvnNAy9Qgz27dB1InEBKRd4n+ymQ8sOzjppeIPmTNpWo7kiiW4yDDk/WKfgsAKnDL
	 +UHvLCk8Qivj6TrzYNalpUCdyhoxByz+jU4EMDUUId4CMD5vtnT2WlzPRprbowvfM9
	 TrP8jEAF/37mGpTCD76uKPb7Oq4v0Lke2o/ZUc5RSWuQhNEZpMajC43HoKR8AfAZHK
	 wrQwzQSjTLjDoPmxoxEVBJfPKBUHStAfly7DeD7jcpBk8d07ZYLPGVs+tmVOEKyhml
	 7f6gIbNc9plgg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 538CE80FC6;
	Wed,  2 Dec 2026 13:30:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9922B2BD
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 05:31:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8AB2A40179
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 05:31:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8FifsCTtLjgO for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 05:31:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C0B0D40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=pzAFsn86; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=ZD663mSc
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C0B0D40082
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 05:31:18 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B22u6NW1858165
 for <u-boot@lists.u-boot-project.org>; Wed, 2 Dec 2026 05:31:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 9OBUm+yY7JcAVHNq2RKguBn/jKaj4qsVBEOkR3AA2z8=; b=pzAFsn86wTh2e4V9
 VIxMmX33RxyQ96pZXewhgjhsoB9N0IzwSDe+sd8C9Euu7Gb6k+gfSapLVEraGYMk
 oUMkfQqv6vSCiyJijd6uUo7KidGCv6vOxXHpZXnFNfEX+6vN/R0DYTtmzwp0vDcR
 Z+NBSS4ls5ffDqFDUv0YI/k3a5FXXaazkzMXjezsDL9ofntSW8dVKF5uUF1sFk63
 JlL2hiEDPTzZCb02ptiDVW8jH4jPWcrc8HtitPBugkHubGudMu4jlYcCQ9hiNITq
 9vddfrFEdPpJZGLl7ByakXxH9GOt2KZ2sKS0+SNirvrJBf0HKdfXfxHGvHaHyWK7
 5BfNRw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9hmya-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 05:31:17 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-33bf1d17dfeso1167034eec.2
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 21:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796189477; x=1796794277;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9OBUm+yY7JcAVHNq2RKguBn/jKaj4qsVBEOkR3AA2z8=;
 b=ZD663mScgKHIJ7Kg9Izx5qB+O2CVtFoPF9MWgttg3C7MD013vz7/uy4JTDWko/6MSl
 bstIMpaHTSL/7IsqD8CWQbja0OypFFiZ06fDJzCjmSnScc7WZsi+FqO1rXeEm8XmV8lp
 8cKIydcvfqKZDwbWqbuAufT+j2ScfDYp8eLa/UWQIli00qbE0VMdHCYkJs8LSfBQk3a5
 5aYeAI08j17laSh+HQ0DjsafD2G/PQGfAWqwGENI2ZLNrA4bNbCve66HgEVp9p1Xsu5/
 uSxXmFdb4HIEAqWVMzvtvWU++nX0a/9BByD5eDzZrMJ2UzeDI+FUxboLKFUt7XANf823
 dczQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796189477; x=1796794277;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9OBUm+yY7JcAVHNq2RKguBn/jKaj4qsVBEOkR3AA2z8=;
 b=hKqJbiqb3oj91+fcJXb+ro91LqoF58NlPisnt+p91ubwdPVYBLsvIHt84drYZWJDoS
 QlGVaYURE5dAO1wJnjb+ScSFgjjj33yvpnHQkjODUa4Ps5LdNhM4uc9M0rswSfnAoaOg
 5vcjp+GH20NE52WP4dSto9a0/FpJy0WSg3rh71X8PtJyCOLM9//Buw8DiaNQneHOsX3q
 YMWEEXQe2StW55J97azQHAJ1st94dTrX1okwhSZU6wbjAiO/nQieJXcVUwUKJZaF1xOr
 sF247kxhD+R/5z7xF066trMx3aVuiuJQMY9334BULntNYEL31F1we0PPZg3ubdtfC0R7
 myXQ==
X-Gm-Message-State: APuU4Z+gdhedTTsSdNmbecy40pzCIZgdS+c9hJswWEbnLJDs01ibF6Wx
 ehh9cfRYxTMai13ELkoemc8gOg9cL1K1n9ogJWFUY48j10DImp/sRE3S0cW5Z+CL/opqmcZINCL
 sfjkpcWUMRa5bP9z5lpZpr7AxpoKMxeo56EKVnSXM3qBvh9IDcdXiqpGP4rQkneeArkt2/5s=
X-Gm-Gg: AZFdTZdoq2Av39nWHZMq/a1/LVVxZIc3jkMOLRgpbr9MnXAdHXuAwrkbXg7cAWIc90m
 HaKvo2fxIEmm9vDYZDqOPEoGrXXAQTL8Ize+5reB3BYuOLt00sqluzFnHYK9cmZKu1MtnJLzgIq
 zsZt7e8Hvu7ba7yJHMKEzOJ1ghZcmfUw+Ku4Hi1JuNYWryoXqFmA/GnCIS0lql+Ws814cX2hj45
 Rqgqn4VE3QWdtKFxVOSlDUPwwapmR59viKI4X5W5ptWqo7Zbtdvs+a9Xzci9T0umzNZfmsxwgEg
 Cjdj5rOLdKDv+d/VObnrr3WXsrXCj3e7xgEwoLAWVaPpNKWNe9PsmqXUEt73+tgEl1Ly66R68EL
 Nxgqcag/bBAwTypGQwoKZ5ig8G1EFLk3xTavwy6kVsShh6hbEv5VOTcWCX9M73p893lYKZg4D7t
 qXqNf/+r3XyLc=
X-Received: by 2002:a05:693c:20cf:20b0:386:c9b4:86e9 with SMTP id
 5a478bee46e88-3872e1b7fb2mr3149070eec.2.1796189476967; 
 Tue, 01 Dec 2026 21:31:16 -0800 (PST)
X-Received: by 2002:a05:693c:20cf:20b0:386:c9b4:86e9 with SMTP id
 5a478bee46e88-3872e1b7fb2mr3149025eec.2.1796189476400; 
 Tue, 01 Dec 2026 21:31:16 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.234.87])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38567cafec4sm126872261eec.26.2026.12.01.21.31.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 21:31:16 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 05:30:46 +0000
Subject: [PATCH v2 4/5] ufs: core: wire MCQ into probe, operational setup,
 and command path
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-ufs-mcq-v2-4-f46da4733bcb@oss.qualcomm.com>
References: <20261202-ufs-mcq-v2-0-f46da4733bcb@oss.qualcomm.com>
In-Reply-To: <20261202-ufs-mcq-v2-0-f46da4733bcb@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Macpaul Lin <macpaul.lin@mediatek.com>,
 =?utf-8?q?=C5=81ukasz_Majewski?= <lukma@nabladev.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Federico Amedeo Izzo <federico@izzo.pro>,
 Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fad25 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=rhAvW2LpFdk2y8TNhmGq6w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=JBHy7aT8qoMhAYvMQ38A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyMSBTYWx0ZWRfXwKiKqjA2AjGS
 Qzq3KvDHFLqAw7NPSJZrV77Nj8Qn9ZUaGLOM7qh9GpreWSVF5srO53nn79O5xagRe18zkzPPvG3
 deBxDHJpETVy3CboMypsngFOJH/ifk0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyMSBTYWx0ZWRfX9NRwloOC/SmR
 c85oiXgBjLBzz014+HRajtHD0lp3apcH2xGjISC+PETjYx7YvZ8Xm7/uqufruwbL+f8IMGURhDM
 7fyMteOolFhMM71ED1rWtJbk9RokeIPvTjbdAK2eq61UBuFePsfZ9HR6qsxlin2HToo1+J0K/Up
 xBFh9qM6y8dfQih9k6vkawTuSqqTyoip+a8b0gkVYSrmO3p3pk/ZbyC3TkXNMPueEOEwubFLmy9
 LIf8445EneNEGO6HN7q/kMOBumZoqGD9gYigizKCFJbqTU2SxY2+wHYDKTJp41sS/zwF6gBxZU1
 laSqP84N4O35iK0ATAwLHZ0SGoX+C+y+bmRn1FsBYvptcfmuFGO4UTYNo1xV+n+qxDGUVsdA/sE
 D/6Y5c4WW89dtA/FLLnZ6aK3EHdolJvKQwURVl7OcUMyUgtQpCmjUPbQXk6D8sS5aEWuM4nr1eE
 M6KE9VTmms/KsNjhiew==
X-Proofpoint-ORIG-GUID: MUVAYWXxLx2HWQiqSsB7h6qADLtYTpOi
X-Proofpoint-GUID: MUVAYWXxLx2HWQiqSsB7h6qADLtYTpOi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020021
X-Mailman-Approved-At: Wed, 02 Dec 2026 13:30:13 +0000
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

Select MCQ at probe time the way Linux does: use it when the
controller advertises MASK_MCQ_SUPPORT and the vendor
mcq_config_resource hook can locate the MCQ register banks, with no
U-Boot-specific devicetree property. The hook is called before memory
allocation, so a controller whose MCQ register banks cannot be
located (for example because its devicetree node has no "mcq" reg
region) keeps using SDB instead of failing link startup.

When hba->mcq_enabled, route the transfer-request list base
programming, run-stop enable, memory allocation, command submission,
and OCS readback through the new ufshcd_mcq_*() calls instead of the
legacy SDB doorbell path; task management (UTMRL) is unaffected
either way, since MCQ only replaces the transfer-request path.

Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
---
 drivers/ufs/ufs-uclass.c | 81 +++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 74 insertions(+), 7 deletions(-)

diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index b922012b740..28b0d830ad4 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -29,6 +29,7 @@
 #include <linux/dma-mapping.h>
 
 #include "ufs.h"
+#include "ufshcd-mcq.h"
 
 #define UFSHCD_ENABLE_INTRS	(UTP_TRANSFER_REQ_COMPL |\
 				 UTP_TASK_REQ_COMPL |\
@@ -416,13 +417,21 @@ static inline int ufshcd_get_lists_status(u32 reg)
  * ufshcd_enable_run_stop_reg - Enable run-stop registers,
  *			When run-stop registers are set to 1, it indicates the
  *			host controller that it can process the requests
+ *
+ *			Task management is independent of SDB vs. MCQ
+ *			selection (MCQ only replaces the transfer-request
+ *			path), so its run-stop bit is always set. The
+ *			transfer-request run-stop bit only applies to the
+ *			legacy SDB path - in MCQ mode the queue itself was
+ *			already enabled by ufshcd_mcq_make_operational().
  */
 static void ufshcd_enable_run_stop_reg(struct ufs_hba *hba)
 {
 	ufshcd_writel(hba, UTP_TASK_REQ_LIST_RUN_STOP_BIT,
 		      REG_UTP_TASK_REQ_LIST_RUN_STOP);
-	ufshcd_writel(hba, UTP_TRANSFER_REQ_LIST_RUN_STOP_BIT,
-		      REG_UTP_TRANSFER_REQ_LIST_RUN_STOP);
+	if (!hba->mcq_enabled)
+		ufshcd_writel(hba, UTP_TRANSFER_REQ_LIST_RUN_STOP_BIT,
+			      REG_UTP_TRANSFER_REQ_LIST_RUN_STOP);
 }
 
 /**
@@ -466,16 +475,30 @@ static int ufshcd_make_hba_operational(struct ufs_hba *hba)
 	/* Disable interrupt aggregation */
 	ufshcd_disable_intr_aggr(hba);
 
-	/* Configure UTRL and UTMRL base address registers */
-	ufshcd_writel(hba, lower_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utrdl))),
-		      REG_UTP_TRANSFER_REQ_LIST_BASE_L);
-	ufshcd_writel(hba, upper_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utrdl))),
-		      REG_UTP_TRANSFER_REQ_LIST_BASE_H);
+	/*
+	 * Configure UTMRL base address register. Task management is
+	 * independent of SDB vs. MCQ selection, so this is always needed.
+	 */
 	ufshcd_writel(hba, lower_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utmrdl))),
 		      REG_UTP_TASK_REQ_LIST_BASE_L);
 	ufshcd_writel(hba, upper_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utmrdl))),
 		      REG_UTP_TASK_REQ_LIST_BASE_H);
 
+	if (hba->mcq_enabled) {
+		err = ufshcd_mcq_make_operational(hba);
+		if (err)
+			goto out;
+	} else {
+		dma_addr_t utrdl_dma_addr =
+			dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utrdl));
+
+		/* Configure UTRL base address register */
+		ufshcd_writel(hba, lower_32_bits(utrdl_dma_addr),
+			      REG_UTP_TRANSFER_REQ_LIST_BASE_L);
+		ufshcd_writel(hba, upper_32_bits(utrdl_dma_addr),
+			      REG_UTP_TRANSFER_REQ_LIST_BASE_H);
+	}
+
 	/*
 	 * Make sure base address and interrupt setup are updated before
 	 * enabling the run/stop registers below.
@@ -709,6 +732,13 @@ static int ufshcd_memory_alloc(struct ufs_hba *hba)
 		return -ENOMEM;
 	}
 
+	if (hba->mcq_enabled) {
+		int err = ufshcd_mcq_alloc(hba);
+
+		if (err)
+			return err;
+	}
+
 	return 0;
 }
 
@@ -915,6 +945,9 @@ static int ufshcd_send_command(struct ufs_hba *hba, unsigned int task_tag)
 	u32 intr_status;
 	u32 enabled_intr_status;
 
+	if (hba->mcq_enabled)
+		return ufshcd_mcq_send_command(hba);
+
 	ufshcd_writel(hba, 1 << task_tag, REG_UTP_TRANSFER_REQ_DOOR_BELL);
 
 	/* Make sure doorbell reg is updated before reading interrupt status */
@@ -964,6 +997,9 @@ static inline int ufshcd_get_tr_ocs(struct ufs_hba *hba)
 {
 	struct utp_transfer_req_desc *req_desc = hba->utrdl;
 
+	if (hba->mcq_enabled)
+		return ufshcd_mcq_get_tr_ocs(hba);
+
 	ufshcd_cache_invalidate(req_desc, sizeof(*req_desc));
 
 	return le32_to_cpu(req_desc->header.dword_2) & MASK_OCS;
@@ -2201,6 +2237,35 @@ static int ufs_start(struct ufs_hba *hba)
 	return 0;
 }
 
+/**
+ * ufshcd_mcq_init - Select MCQ or SDB for transfer requests
+ *
+ * As in Linux, MCQ is used whenever the controller advertises it and
+ * the vendor hook can locate the MCQ register banks (for example from
+ * the devicetree "mcq" reg region); otherwise fall back to SDB.
+ */
+static void ufshcd_mcq_init(struct ufs_hba *hba)
+{
+	int err;
+
+	hba->mcq_enabled = false;
+
+	if (!ufshcd_mcq_capable(hba)) {
+		dev_dbg(hba->dev, "MCQ not supported, using SDB\n");
+		return;
+	}
+
+	err = ufshcd_vops_mcq_config_resource(hba);
+	if (err) {
+		dev_dbg(hba->dev, "MCQ resources unavailable: %d, using SDB\n",
+			err);
+		return;
+	}
+
+	hba->mcq_enabled = true;
+	dev_dbg(hba->dev, "using MCQ\n");
+}
+
 int ufshcd_probe(struct udevice *ufs_dev, struct ufs_hba_ops *hba_ops)
 {
 	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
@@ -2243,6 +2308,8 @@ int ufshcd_probe(struct udevice *ufs_dev, struct ufs_hba_ops *hba_ops)
 	if (hba->quirks & UFSHCD_QUIRK_BROKEN_64BIT_ADDRESS)
 		hba->capabilities &= ~MASK_64_ADDRESSING_SUPPORT;
 
+	ufshcd_mcq_init(hba);
+
 	/* Get UFS version supported by the controller */
 	hba->version = ufshcd_get_ufs_version(hba);
 	if (hba->version != UFSHCI_VERSION_10 &&

-- 
2.53.0

