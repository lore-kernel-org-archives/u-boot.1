Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E168606A334
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 12:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PacVwjkd;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dUMecLyS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+mcQ1Ej
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 55DDD810BF;
	Mon,  7 Dec 2026 12:02:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GL1QgvCm1yPu; Mon,  7 Dec 2026 12:02:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4923080FA1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796644962;
	b=iWS/WYWFJUR8FjxeCUe+0NAB/K01ojsq2t9mtb5whqcER463Vu8UOo6t+VeQPA0pS+cf
	 4XIGg8xUG4kzQXwuG659Ff5NYvIahmQtwcxRBgntDRRFKwgRwb2GGovZqOROl58ipKOJ3
	 x2WBvjRi/5pGUsXt268DyQvPzAFGJrl4MNnrglJFDnHCm/XeTz7PEF1py6e2PON4o03eD
	 TCdsI2nSA0estpE41tJZA7z30viIlfx+nqa3ho9UlR7VOYI4A3eb3FHSEfbmAiZeERV4W
	 gzTYd3pEjWmwXDhHbHx0XFnWG6yOc7bar5zWS9p2D5nf4HgkQv4TeA9/6B6OSX/kp3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796644962;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xsEDCuf9vnqBuV1jXT0P5jz44gwUbsRxR6ZrF0F11tA=;
	b=RbKkia9tJWhtiTeBJtiPOv/iEY3vMtuurz/tGUa//PGYqLLbXWMeXDBG3tmLUXarSAAS
	 EyMemZw0SEF6+EjmCssu9BK2sXVEuN17uMhe3SEdzgTH4nKukN8owxr7pLQo9j3WcyZQr
	 sxahrPxd+9BB/W8vlVQNbcQBzov+VoOYSieYbCQPmRNCeGhqyODA/kPKpDvNptLnxaABs
	 C3zHlcbCnXob/t9JUgaM8YyL3kBrZHXCWwuv1whVIhLr+axa/21X+XD5NQ/o06TYN3yjs
	 3HJRBSNPzLHQn+SBlxQK3wcCTDvA2GjwSyHwzMqeUjI3084xwL2kHPQBkLiOje3v5vA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dUMecLyS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+mcQ1Ej;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796644962;
	bh=xsEDCuf9vnqBuV1jXT0P5jz44gwUbsRxR6ZrF0F11tA=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=PacVwjkdb7RrHGoEVo9dHZag6fV1gIfTDTOwMMisPzaNczau3VParA5RJ1fNByq+P
	 O+bD1fTCKTi2fFinQSSEI+hSQ0Dk6Zp/yLWtLcCoSO/9tH4kPb99uTg+z/wCYknZ+j
	 suCpdKGXJbEoP+4lMg13Xk1/UzuDku+wKcru18K+L6fXVKl7//qHgww63JmFDA1Aqy
	 7EntS2sobq1olu95LoTnkrWPhgcpwPGMohFqFdM6AO5d3qKcT7MRTh4tZTd1hB3WTt
	 8hQGGDplNNMKxj+7ykuK7QSWj5JK7HEhIBMQSfeCxPL8C9xuJGaNA0aDukpDdmZAVL
	 EoD2ohIeSqmPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4923080FA1;
	Mon,  7 Dec 2026 12:02:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4AD7FE0
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:02:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3C89F80FA1
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:02:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rST85KCBc2x1 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 12:02:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A4D9F80F97
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=dUMecLyS; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Z+mcQ1Ej
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A4D9F80F97
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:02:38 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7APr24069573
 for <u-boot@lists.u-boot-project.org>; Mon, 7 Dec 2026 12:02:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=xsEDCuf9vnqBuV1jXT0P5jz44gwUbsRxR6Z
 rF0F11tA=; b=dUMecLyS/CN+mdx2frHjIvQzXC5T7M32tTksq0OiRgkf7QQ2EZ3
 hMaMP9ILaTaK4ToH2hksY7oXuxDJYumbfwsUs9tV2BhqQ1IdNxDtObYnXiaxT6ce
 8M6sFVw4PXYFZbnvmEeJWcnW+aajzDvEw9Egh1gqgKIvkXVC/i7BJTc6IEHdIrsA
 xd6ZhPjXd+XmRIfES98JnjKElGtiq+347YykQVdNp0d7rjYrxNx+nypC7efcDygc
 NTTDH6aN+OLM0XE/Mf3EoCfnLMfBMAUF+8Y4CY3riOL4Ks/Vmhol3j4DHz/0srkl
 qrpbIngMHz/EKOT4JJYsCFXmIQKkIhKSGtw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8gnqj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:02:38 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38531c1a566so9360707eec.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 04:02:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796644957; x=1797249757;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xsEDCuf9vnqBuV1jXT0P5jz44gwUbsRxR6ZrF0F11tA=;
 b=Z+mcQ1EjRlRQwb6cjU2IKtIsWPwppTbb3UDCxNRZO6JrcZAmLFKulFmBDqC7MCFVn7
 61I16RcGIL30bKD+S+pL9+pwsup3IatG+rKjYp7S18H7II2n+cWLVcwGTQXTqUB0vskp
 +LFYt6Y6kMgc6omNfMYSF/YuY/odhAGmF/IBYIUdddnlc3tC32Qlrcnrj+Ct42hRp51l
 oGVfbaJdvdrdo7dP/fvK7OVuyQF+6bM1SU26K5kERRzl58u9ABiiNNFhW4fyQ0QdIXca
 2U+kRH2S9B0Y4DBLBE3fqZw11+B8Pv9KfpEkNt/7r3zhDgTDC5BEHjlPnWvEM5CjkOA5
 HTIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796644957; x=1797249757;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xsEDCuf9vnqBuV1jXT0P5jz44gwUbsRxR6ZrF0F11tA=;
 b=xGpCtcT2A34KHePyVnGd6ox4KHbM3ml4SlXXngaigoxXYQI4cBELG2ZElulov34sud
 lKjbKQW/955mOGJx3F24q5oKfhIB+9y0jauE2BHW19xCqpNHxr4vqbyVxQcXJUuGL/6P
 cXFm8VtLg2CVtJhwK1BQ5+k2ASkWk0HTV7XMMTfMy94tVYIF5dXYK6ULx8iNTulk5xiW
 HyCfMqpZUv4bPUTv+nMUG2KH1RZXl67wOMOlFSet4PJ7N3W+l2N4nfmZpU7JHmbRT3DK
 hx3g4yv+xu7mHLrZlnYLnnuzTmS/eLlVW7md9cyLszjF4YJU9Q2LqG1tVCki2X/17nbs
 2NmA==
X-Forwarded-Encrypted: i=1;
 AL+hErGr+BKOlGsgkehjkPQ3YK/EJ8Wc4D83Aa/MJavYLonnVhR7JrDGuB1FbJxMVR9FykefC9IpXsI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGsgDpe/RCtRPmeIbqMk+1C0Z+8Fb+6+lUKvZsA0xVGNFGB1aeT
 xyF12QuCFWi9Q5p+GD621L2QC8QVhp5Jf2vm4KU24Su7096S2Oj4ev/DfZ4DzyPzNreVCSW05g3
 2Fc99/CVkkYs6ldCNNDq/FXIYyQZuirv5HIBovLXkhvv2J4AteJfH9nERGAiQ5fFNcHeA6Eg=
X-Gm-Gg: AZFdTZdNgIDeXiS7+DbuyFldX1xegpSPYRQ/7dsIIP5Jbr9jBOhKAvCSfJTYv4Omac7
 gSI0WykwLAHk/u6BFmgi774b1tZ3UX3WyntENbrVf5eeGnpjXKU1d5OVQebyDXwvQyxfG3tWd2S
 QZZeMePuJ43n+JLczvwP7fpCX8UOkh0z9rLeRcHEOI0GPiv21PrcyVv9HgnOkpmkQcYYEaespMT
 7Xq4udDHaAWZN9Z5Nbg5oY9NlMsgsTzBs9FKha6swzQEcUgkHSjDjq+U4eJ0PtJWm8jfihNuWsG
 JF0FVGxVL/2FIBfr+nBiMN3LeDIpZh1u4IWe+MVBWZrIAnD1OnKGEiL7wiyCMrPz0Hte6FL0LHZ
 ZS+1lf1zeiDhgavCJYmZnxvRlmHdpxYDaI3hps0+NEck1d0ac8hjWWIHbs2kjeAkqxV3spKAZ/e
 krMGFT3eAZu31mWQs86v3DX7aUV7OMAExjZGFOPzgK/etDwAmseLjZJIo+xeRcgV9pUhU=
X-Received: by 2002:a05:7300:b214:b0:384:e31e:3c58 with SMTP id
 5a478bee46e88-38752173748mr15825417eec.33.1796644957241; 
 Mon, 07 Dec 2026 04:02:37 -0800 (PST)
X-Received: by 2002:a05:7300:b214:b0:384:e31e:3c58 with SMTP id
 5a478bee46e88-38752173748mr15825368eec.33.1796644956574; 
 Mon, 07 Dec 2026 04:02:36 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875222ff7fsm45542416eec.25.2026.12.07.04.02.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 04:02:36 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com,
 aswin.murugan@oss.qualcomm.com, lukma@nabladev.com,
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com,
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de,
 nikroks@mainlining.org, jbx6244@gmail.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v7 0/9] arm64: qcom: Add initial support for Shikra SoC
Date: Mon,  7 Dec 2026 17:32:17 +0530
Message-Id: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfX0tGymbqgswPN
 QTIvKZH9t0r7qOgLaNluZJ6FHs/M30DSHoqwA5Uyp7voKcMgL9G7bLYHERs733c0ZApcZtvjzAy
 bjuLJBKSe4mid5k8fArxL9aqAoKUdlQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfX1C+mMETbzVlq
 hjhd3lrSLMiNNOdQDir4YfY5HiTM11DYlLPgJtFzVJ4DWATin2alWggFyLEEpQtS7VHJcvmfgSU
 mXq0UcdrwGI/4acAr4k+MnAxFa7OeOV05N5T49FJQkB0qbC6LiKDuTe99j/C6Gx/fWRQt5WbNol
 A1KJJT0dZgoo3OEiAN2ZcDY5mv4dMbZrqnactfoPUW2ePvRkuTcMaqjpDDV9ZFhp8F4X5GGVtom
 3RJGVkT0uprfnKoKq6iXZVJimulOJhXTTzJ7NWCppjyBe45LEGpJWUU2tniIz/N+uNk4PlKGxBf
 JiQVEKnxMwt5MvNR2s7FiriAjZYh0qjYlRNleTxIfOz3+k1WIwYrbI7ICKfOSbtyRcW8PeccPNL
 7yXqp2XzKcE8lvTJlXl26C1ufzqjM15v0xCkuQAtCN4qOR3FzqT3NMvbaYNrJM8VyvIVmpBuF8q
 8h8Kw+wofwKFCzzcT0w==
X-Proofpoint-GUID: yaJVhM2sdcd-IJicVXXJzr3b7MCbSdv6
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16a05e cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=gu6fZOg2AAAA:8 a=bqDEmNPrtPROu9P4UIcA:9
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=2RSlZUUhi9gRBrsHwhhZ:22
X-Proofpoint-ORIG-GUID: yaJVhM2sdcd-IJicVXXJzr3b7MCbSdv6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070037
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds initial support for the Qualcomm Shikra SoC in U-Boot,
including clock, pinctrl, SMEM updates, USB and configuration changes
required to enable early boot on Shikra-based platforms.

The series includes:
  - GCC clock driver support
  - Pinctrl driver for Shikra TLMM
  - USB hsphy & ssphy support
  - SMEM update to support higher host count required by Shikra
  - Defconfig updates and Shikra-specific defconfig
  - MAINTAINERS entry for Shikra platforms
  - Documentation for Shikra platform

Thanks,
Aswin

Changes in v7:
- Squash "clk: qcom: shikra: add USB clock set rate support" [1] into
  the GCC driver patch since USB support is introduced there.
- Update Shikra IQS defconfig to use exit-gunyah.config and
  tfa-optee.config, dropping the duplicate TEE/OP-TEE settings.

[1] https://lore.kernel.org/u-boot/20261116-shikra-usb2-clocks-v1-1-1807bba5f437@oss.qualcomm.com/
Link to v6: https://lore.kernel.org/u-boot/20261124164700.1606518-1-aswin.murugan@oss.qualcomm.com/

Changes in v6:
- use CONFIG_IS_ENABLED() instead of IS_ENABLED() for TCPM check in qcom-qmp-usbc

Link to v5: https://lore.kernel.org/u-boot/20261103134351.3532864-1-aswin.murugan@oss.qualcomm.com/

Changes in v5:
- Use GATE_CLK_POLLED() for CBCR-backed gate clocks that require branch-enable
  polling before use in clock driver.
- Align the Shikra USB3 QMP PHY driver with the upstream Linux
  phy-qcom-qmp-usbc.c driver
- Skip remote hosts beyond SMEM_HOST_COUNT during partition enumeration instead
  of failing in smem driver
- Add MAINTAINERS entry and board documentation for the Shikra IQS board
  enablement patch.

Link to v4: https://lore.kernel.org/u-boot/20261021160916.3894471-1-aswin.murugan@oss.qualcomm.com/

Changes in v4:
- Drop DTS files already present upstream.
- Keep only the IQS board variant defconfig, remove the CQS board variant defconfig.
- Add documentation for the board.

Link to v3: https://marc.info/?l=u-boot&m=178668446732727&w=2

Changes in v3:
- Added USB3 support
- Created defconfigs for IQS & CQS variants
- Added WDT & fastboot configs in the shikra defconfig

Link to v2: https://marc.info/?l=u-boot&m=178595470886921&w=2

Changes in v2:
- Added USB hsphy support
- Ported Shikra dts files from Linux linux-next branch
- Created config fragment for debug UART

Link to v1: https://lore.kernel.org/u-boot/20260615121828.1798789-1-aswin.murugan@oss.qualcomm.com/


Aswin Murugan (9):
  clk: qcom: add GCC clock driver support for shikra SoC
  pinctrl: qcom: add driver for shikra SoC
  phy: qcom: qusb2: add Shikra PHY configuration
  phy: qcom: add QMP USB3 PHY driver for Shikra
  qcom: smem: ignore partition entries with unsupported host IDs
  tools: qcom: mkmbn: add Shikra board mappings
  qcom_defconfig: Enable Shikra clock & USB driver
  configs: qcom: add debug UART config fragment for shikra-evk
  configs: add shikra defconfig, MAINTAINERS and doc for IQS board

 board/qualcomm/MAINTAINERS             |   5 +
 board/qualcomm/debug-shikra-evk.config |   5 +
 configs/qcom_defconfig                 |   2 +
 configs/qcom_shikra_iqs_defconfig      |  30 ++
 doc/board/qualcomm/dragonwing.rst      |  16 +-
 drivers/clk/qcom/Kconfig               |   8 +
 drivers/clk/qcom/Makefile              |   1 +
 drivers/clk/qcom/clock-shikra.c        | 363 +++++++++++++++++
 drivers/phy/qcom/Kconfig               |   7 +
 drivers/phy/qcom/Makefile              |   1 +
 drivers/phy/qcom/phy-qcom-qmp-usbc.c   | 534 +++++++++++++++++++++++++
 drivers/phy/qcom/phy-qcom-qusb2.c      |  14 +
 drivers/pinctrl/qcom/Kconfig           |   8 +
 drivers/pinctrl/qcom/Makefile          |   1 +
 drivers/pinctrl/qcom/pinctrl-shikra.c  | 478 ++++++++++++++++++++++
 drivers/soc/qcom/smem.c                |   5 +-
 tools/qcom/mkmbn/mkmbn.py              |   2 +
 17 files changed, 1474 insertions(+), 6 deletions(-)
 create mode 100644 board/qualcomm/debug-shikra-evk.config
 create mode 100644 configs/qcom_shikra_iqs_defconfig
 create mode 100644 drivers/clk/qcom/clock-shikra.c
 create mode 100644 drivers/phy/qcom/phy-qcom-qmp-usbc.c
 create mode 100644 drivers/pinctrl/qcom/pinctrl-shikra.c

-- 
2.34.1

