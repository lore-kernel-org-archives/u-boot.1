Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE34C606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 16:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sMXdeCUe;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D6xJzWdS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQS4Hhiw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 88E4D81EC4;
	Thu, 10 Dec 2026 16:53:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SOZt2B3qtpFC; Thu, 10 Dec 2026 16:53:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 838F181E55
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796921596;
	b=Av/vb01coIngn4/f9WxEu9DOgfSHnHqQvGc5/Q4O45dsalFBzDgOcPTHGsFatzEGApgi
	 VfC6b022yL5m8WSoK/iiqsvR3QS4vIULgJkARQS9jf/xwGFWIZEyXlYQlRUHMD+u66K+6
	 t/ymNegAlOmxyToQ3ZE1XH5RD5yOfkzWVa8j4w5zjnyi3LWo9XJ8h5rn2He6HOEmfbUAq
	 6AQ9IeErOQdkLHuCjzNYwsAxGolPcmk3kGYGiTftGos/vvDUy/QLpJ/napSYpt384QkHA
	 db+unYqcQj+//mKu94ZzA+Rz9DL42b1N2B+vqCOX7t7OKoKQlyB1wJMZ6UsFde0O8OQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796921596;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ovs0WTj7Y2i5mYXgoXEl8XmmflCkKRBqo7RcqGfFooU=;
	b=J6aT9GVs8ijRoS4iMGEex++zAvawinQ7mGcuk8r4t9h9/qYMRrdkRdvwXCkexfns5kSy
	 Z/nUF+DZuBsq0BGx4HHU9rEgGBFq+tAsvaW9i/g75bwjD4WD9A53iMcFeW04rjerXwlIi
	 RskpmesGsDRG3BQ935H5jrlFB6yWxRX7bW5g/7Km71dOk0xR/k5+GwNxSvM50qSQWTaVU
	 2elefo2DYklPu8pu0onzT3fjalhgjlCR12REbC97qqMEPCAfRoIvuGnNT8IrGSm1q5IGT
	 WRC73oF4guPGv+Mh89nFjNFZNAuixeGdpxRzvI1IzC/mEmu80IAYD8wIJus21Jl3JWA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796921596;
	bh=ovs0WTj7Y2i5mYXgoXEl8XmmflCkKRBqo7RcqGfFooU=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=sMXdeCUexDbEqJhm0nNDrtTzqZAUoVPmw6OwHoFevXdRqc4YAk6rb2hW3T2NB9Npo
	 pxLnDYs6yaO2rCxjPjXvc8uHIna3ZHetWTMfMWZaLQpuPbMgh0E9NGkM7MfLikkxEF
	 1ISE+a8PP6Mkrx7Rtno2YXIvmTh2g+RNIpeLeyZ3RmJrkh9IcDI6iIW9Y+apeR/zyl
	 09H3d/xvsTWZR4TFChkiUEseUN4HiBz5qzsr8cwDY4pXtq9L4xHOVT1Gk4CkbhCm3K
	 lH9QeLGZqFQRJY2w5fwlh03r4M0/30nF2ACKdT+zfmRXDWu0Y+tzmFe+fr6OtPiC91
	 N9ysOuNdozxJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 838F181E55;
	Thu, 10 Dec 2026 16:53:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C5252FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4CE1E400E4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xSrfqrLPp_I2 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 14:42:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6CF7D40071
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=D6xJzWdS; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=MQS4Hhiw
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6CF7D40071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:23 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAD2bAo3749405
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=ovs0WTj7Y2i5mYXgoXEl8X
 mmflCkKRBqo7RcqGfFooU=; b=D6xJzWdS8apuiL7P2Jw0/h1cu9cu/F2GA6sn84
 n6exlC5yhArVyNZ6fFLxTG807p2isBKyNFq9w8qwu/okfjRVZ8fyzc72CrxDD5x2
 N+JCHwlgIP/HWdutGJqlLKPhteLhvSxBxsDR5vL0x7hdlmNfIc5d63dmpKpx2WML
 CqdKI8ydy4WeOOAsC54ewsxAZ+yPpbGEXfdzZKKj1oaez4HKrE9f50kuJb8ER/Md
 qsyKsCqILpJ0EHSc1BkfdSol3H1Q1vCvDBPd6/vC6rIvDcLwB/lgIUPhFWdQtCmX
 2nLnulbbgCxCS720GsEkVX7jHxJvQpKpmq+u0P0pbd8Y755w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnphmjw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:22 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-386c4e8b81eso222596eec.3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 06:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796913741; x=1797518541;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ovs0WTj7Y2i5mYXgoXEl8XmmflCkKRBqo7RcqGfFooU=;
 b=MQS4Hhiw/fcFp5NzbgCxt+CnfLrieWXLWNlq24a9oeTmrZU7INeKtvGc5m3i/mH9io
 96sCoHm/ZKyVHlH7qKYGs/NmBYB0tCU8NXAiVdh1W62ushXO4kvRe/6STLf7HJjj+jPV
 Qn/cjqFQ0xV/W3RdYpLtVbQB3gE8J5fGbEYrAHJBHX9FVXG78HAIkHUHFYlNBx8R7MW9
 uF6vkoupPbIrRvXFAtfnxb9SPvHaS0APoMY+4ctvBxtdaoUlANhsuaOxF4t2ch1ESATp
 YX4evIsf6TNtn4e3+fOplOPRquFowDAMpVx1nW4MLiSsVC3TUIPgVgJh+gz0+0tztk2s
 b5mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796913741; x=1797518541;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ovs0WTj7Y2i5mYXgoXEl8XmmflCkKRBqo7RcqGfFooU=;
 b=HT9NmudKJmQ2gpokNiPVukYbr9jHW/EG6yDndGkpOpcSrloUmBpXFyCOwGYbAmwBt1
 lCN5UDxBGOteL2QYFvcW2csfPBHbr9gLQyAtJB5SqaBAOO/eXdhp5qVTJDRTn+cQhsSf
 0fmXd4bU//PoMeFmD5Z87S2KWhEFjvzhyZmhueiXzq6WSlTV1kuE7gmxahrp0yVnvKA8
 4nZ/a1UXA/QSQQtrWKte7f3H5TOI8r15ibmGDe5VAGofz7+GR25jwqGMq6au61FMu+II
 UJtZDoRmVGpgFH6KmLHNc+E5u9Bsomt6whpe0rdm/tLoaP52zvHeIbIzdJRRtVu3QKCG
 ainw==
X-Gm-Message-State: AB4q+uE+g/rQAnfnO/Sdp95PWyj8oymnzANFfdLO+iJ4iKFTEcF0wyoW
 t62TCy4R/K6oJ5DrEiUNF8uIYDmpEfb/hOfj+jaZpzny73VG7strVTBqJBENDSJYv/3BK1M2ol+
 PwL0NehsdeeqsMq8umTUA/dljELb4cZs0xsNKNB9cMc/exNznB1xgLK2w4rGQ8hUQS3Lrk8I=
X-Gm-Gg: AZFdTZdXkzESDmdNn3RLzBUbjIBUnNvIsy0CAcBhCVaWg2dCFhvL4TZn0lkrF3iVNNA
 uM6cs10yXPnZeufyx8hSuD/tp0ZGml162RyHa18TkM0NNBYLVUmRMGH+IfMZ3wSEY26aJFhgbyC
 RleIeeFq552Bu+gjrdNqQk0MdPR1geTqXBNaabeu0hUfT1lGm0u1BKxvE+QkFvfhA4nq8lgC/+7
 t+sHwuf4N8QQOAvATp4yk5jeV8DAtw4t3y/u3xVXPhOZbAnB4CTzSaGPwPIIIPyGfwfMsZ1+pDq
 Xka/YjWpHvlunHjMZHkOAKaebKjZdis+Gv6Bw0+LKm9bknn01oB4jHWYcO9vM+FfX69G64yNMJ2
 dFEOC29aDZBMr+nbAiWPaSBD6JqDsvQ4ajOkBFBAsdt2iqTtqQleTsXpBVFkmH6QzNDZ0vSWdDy
 GQbR+8jzIn0Ko=
X-Received: by 2002:a05:7300:a94e:b0:36d:cd5d:d809 with SMTP id
 5a478bee46e88-389c3a8332amr9051722eec.1.1796913741000; 
 Thu, 10 Dec 2026 06:42:21 -0800 (PST)
X-Received: by 2002:a05:7300:a94e:b0:36d:cd5d:d809 with SMTP id
 5a478bee46e88-389c3a8332amr9051638eec.1.1796913740175; 
 Thu, 10 Dec 2026 06:42:20 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.234.76])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befc8e83sm17714876eec.26.2026.12.10.06.42.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 06:42:19 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Subject: [PATCH v4 0/5] ufs: Add UFSHCI 4.0 Multi-Circular Queue (MCQ) support
Date: Thu, 10 Dec 2026 14:42:11 +0000
Message-Id: <20261210-ufs-mcq-v4-0-65b56cb79cf3@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XN3w6CIBgF8FdxXIeTP5J01Xu0LgAhaSkJ6mrOd
 w9s5U3dfNvZzu98MwjaWx3AIZuB15MN1nUx0F0GVCO6i4a2jhngAjOEMIOjCbBVPcRccMIkrRg
 3ILbvXhv7WJdO53cOo7xqNSSeGo0Ng/PP9dWEUu+zyr+rE4IFRIKXJTaUc6KPLoS8H8VNubbN4
 wFpfMIbj2fjOHJDWS3onhCp5B9O/nASucRUI0aE4FXxgy/L8gKaC3zaNQEAAA==
X-Change-ID: 20261126-ufs-mcq-29a936b4869f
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
 Federico Amedeo Izzo <federico@izzo.pro>, Johan Jonker <jbx6244@gmail.com>,
 Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfX9Xf6oSeTcROS
 K+OPTPsaDNFYE7z1u6I8mmjOaMUQNkws03J9In9LAkH5eKPenmwIAxPFQmx2CZpm5l9PfNUSpXr
 urQYtAUTHZFhjHaBTAXk+4eQV7uFhRKB8A+auULAYeYAxm5mk648u1tQF8BM+xO4tagisfQuJCx
 h/RfEa2cZxlVTN/6YHHZv9J7IILjw/qtFjCpxe4goJqOKF+7Zu9+8Yu4rMtOeLCoJI+KFvzrjtK
 W7O5esKEi6pN7+21n1twJ8ZDRUO6pBoPAUJSXR4OBQkUROC7Ohq0VoAJnfivF2Z2iaTBirHDYCB
 k95+UWZo2OqL+6D2dKp48ZD85usCQ+iiqrPVuslbYdKQIS5RP8KxUriZU3p+KvLVKdDpiAO6e88
 qV0PQdLzFXIG8z14uuEQWr43PArY8pRaOdEdLdBmO38tXXBfz8jZakJWbJh5rJfGZKw2jeQ+puM
 PsLiEcQvNcN0DUU4b0w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfX7f7DFBkNO27K
 Wqkm7WtBZsRZracdgU4wMR+jmecwtiYzCa+A+JxZnCbEN1sSPnppvfZeWlLMzPdMH28PqPlmoR4
 g3CNFqDTUV7QaHC+xt6P+uCaNhhPxtA=
X-Proofpoint-ORIG-GUID: a9rLJrY-JAuIi8CNE19l-u3XbOrV2Jg5
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1aba4e cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouec130AJoygNlaUURN6KQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=cv0NpnUfSOIOBEBcz-wA:9
 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10 a=scEy_gLbYbu1JhEsrz4S:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: a9rLJrY-JAuIi8CNE19l-u3XbOrV2Jg5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100058
X-Mailman-Approved-At: Thu, 10 Dec 2026 16:53:15 +0000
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

This series adds UFSHCI 4.0 Multi-Circular Queue (MCQ) support to the
U-Boot UFS core driver, with a Qualcomm host-controller implementation
as the first consumer.

MCQ replaces the legacy Single Doorbell (SDB) transfer-request path
with a per-queue submission/completion ring pair. This series adds a
single SQ/CQ pair (queue index 0) driven with a strict submit-then-poll
sequence, since U-Boot only ever has one command outstanding at a time
- there is no need for multiple queues, an outstanding-request
registry, or interrupts.

As in Linux, MCQ is used when the controller advertises it in its
capabilities register and the vendor glue can locate the MCQ register
banks. For Qualcomm, that is the "mcq" reg region of the existing
qcom,sm8650-ufshc binding. Every other controller, or a Qualcomm
controller whose DT has no "mcq" region, keeps using the legacy SDB
path. The MCQ path is built with CONFIG_UFS_MCQ, which UFS_QCOM
implies.

Patch 1 is a standalone fix found while testing: ufs_scsi_exec() now
returns the error from ufshcd_send_command() instead of decoding the
response of a command that failed.

Testing:

Each patch builds standalone against upstream main with
qcom_defconfig (ARCH=arm64, aarch64-linux-gnu-), with and without
CONFIG_UFS_MCQ=y.

Board tests ran on v3, with CONFIG_UFS_MCQ=y unless noted (v4 only
changes how patch 4 programs the UTRL base, see below):

  platform          MCQ capable  tree / DT                   path
  Lemans (SA8775P)  no           qcom-next                   SDB
  SM8650            yes          upstream DT, no "mcq" reg   SDB
  SM8650            yes          "mcq" reg added locally     MCQ
  Nord              yes          + Nord v4 series            MCQ
  Nord, UFS_MCQ=n   yes          + Nord v4 series            SDB

On each: ufs init, scsi scan, scsi read, scsi write and boot to Linux
from UFS work. On Lemans, SPL also loads U-Boot proper from UFS.

Nord support is not in upstream U-Boot yet; the Nord enablement
series (v4) was applied on top for testing:
https://lore.kernel.org/u-boot/20261105182614.2405482-1-aswin.murugan@oss.qualcomm.com/
This series does not depend on it and applies to upstream main on its
own.

Changes in v4:
- ufshcd_make_hba_operational(): keep the UTRL and UTMRL base setup
  where it was and only skip the UTRL writes in MCQ mode, so the SDB
  path programs the same registers in the same order as before (Neil)
- Add Neil's Reviewed-by tags to patches 2 and 3
- Add the board test results requested in the v3 review (Neil)

Changes in v3:
- Define struct cq_entry in patch 2, where struct ufs_hba first uses
  it, instead of in patch 3 (Neil)
- ufshcd_memory_alloc(): return ufshcd_mcq_alloc() directly (Neil)
- ufshcd_mcq_init(): drop the redundant mcq_enabled = false; the
  uclass priv data is already zeroed (Neil)
- Add Neil's Reviewed-by tags to patches 1 and 5

Changes in v2:
- Drop the U-Boot-specific "enable-mcq" property and its binding doc;
  detect MCQ as Linux does (capability bit plus the vendor's MCQ
  resources) and follow the Linux bindings (Neil)
- qcom: read QCFGPTR from MCQCAP and take the Operation/Runtime banks
  from the "mcq" reg region; return -EOPNOTSUPP without it, so MCQ is
  only used on controllers that describe it (Neil)
- Free mcq_sqe_base on the error path (Neil)
- Poll UFSHCD_ERROR_MASK during MCQ completion like the SDB path,
  reset the OCS before each command, and stop the queue after a
  timeout or fatal error instead of letting SQ and CQ go out of sync
- Add CONFIG_UFS_MCQ, implied by UFS_QCOM
- New patch 1: check the ufshcd_send_command() result in
  ufs_scsi_exec()

Link to v1: https://lore.kernel.org/u-boot/20261129-ufs-mcq-v1-0-1a9552f4993e@oss.qualcomm.com/
Link to v2 review: https://lore.kernel.org/u-boot/a445cb3e-a1d1-4244-a878-8ff670c3056f@linaro.org/
Link to v3: https://lore.kernel.org/u-boot/20261202-ufs-mcq-v3-0-b24e163aa980@oss.qualcomm.com/

Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
---
Bhaskar Valaboju (5):
      ufs: check ufshcd_send_command() result in ufs_scsi_exec()
      ufs: core: add MCQ state to struct ufs_hba and vendor hook
      ufs: add UFSHCI 4.0 Multi-Circular Queue (MCQ) driver
      ufs: core: wire MCQ into probe, operational setup, and command path
      ufs: qcom: implement MCQ resource configuration for UFSHCI 4.0

 drivers/ufs/Kconfig      |  11 +++
 drivers/ufs/Makefile     |   1 +
 drivers/ufs/ufs-qcom.c   |  31 +++++++
 drivers/ufs/ufs-qcom.h   |  10 +++
 drivers/ufs/ufs-uclass.c |  80 ++++++++++++++++--
 drivers/ufs/ufs.h        |  39 +++++++++
 drivers/ufs/ufshcd-mcq.c | 210 +++++++++++++++++++++++++++++++++++++++++++++++
 drivers/ufs/ufshcd-mcq.h |  52 ++++++++++++
 drivers/ufs/ufshci.h     |  47 +++++++++++
 9 files changed, 472 insertions(+), 9 deletions(-)
---
base-commit: 40bafcab3bea0511eb3925da2f0fdc1df9758e3d
change-id: 20261126-ufs-mcq-29a936b4869f

Best regards,
--  
Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>

