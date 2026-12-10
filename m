Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968CE606A329
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 16:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eWFreNL6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cw68m48m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PfSlEHFp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 92C8E60B39;
	Thu, 10 Dec 2026 16:53:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XXSOSNzv2GY0; Thu, 10 Dec 2026 16:53:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 651EC60B5A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796921604;
	b=EaaZA86DHHyFgU47Muk7bOq8WkMxW1sVuyR3bHC6aV3tAO1Z3aFVKSu+6+I/pho8H9am
	 tEwkJjAPNXKG71p7bdWTcBrNu1QCcF8o/vM0Zmxqi874X8rklkb7hOc0A3sIHu8VQWpBS
	 Dl8/pvNmbmBiwDP+xYlnekOKuwhIQ0RY+EU6HyFgua+a2GNX1GzAqU9b+6cV2fbAQoxUH
	 VHlkJgcgz1LBtqfMrDR0Djn3rJYcaQexx7Nu4v8v9iyPj70TTgJHaP5XyvJbZk92j6DFT
	 H7Ajnb4RHIjDJKICNUo8LuowSNPFdaE7LWK+GY6kAFCU5LYdViQxzjzPYrpgiY4ujpQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796921604;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wzts40HkgAVSDHvZeWJ+qMwB4fu8vndS+Z8F00Knhc0=;
	b=hda02U9vf853KpUzZMXWbLj3d3jbY5JvyLBe3pigFROwbvVZv1zHe54apitsnNLUfbCh
	 IFzA5pnFkYO877grV9kKSMvE+xu64nvevYAFDj78NEqfYtmHX9HvufFOh4fr4KOq0xCPJ
	 FykOcWGk+kFFlCvXHBEzWNEQhR7xcO+FU3qu0886CYLCaTg8t7X32QLJkDqEyA2NrfTed
	 qChy3Ocsz47VuuUf+TInUfBg1Wf83VUDIAKyEqSdQRPnzJtlvJLn3rRt3NbP40vgvIki4
	 G4JleQ/xVCD+7NXWL6emBgAUf/w2zWJdjhKEa58NZz9MkSYJZslSLboU7upD317SuHg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cw68m48m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PfSlEHFp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796921604;
	bh=wzts40HkgAVSDHvZeWJ+qMwB4fu8vndS+Z8F00Knhc0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eWFreNL6xwOf2z2jTa6rK6A3aX76iMuyR0+mg+1yuoglxVngIlO2lQlRD++nUjUnb
	 cSnbiuZWWh/mxsqPopLPkC5heUTyookYGlIZrA0huC078IJYe0mrxyYH9xf8xEisGG
	 u/ri7Z/0Vu0c5WnV5af66j5lvOPb24yXH8+sU32uOFSkYYn53TpM/KSbJQkwzW2Nbu
	 lMW16Q2TG5L3ekBahR8xlzGbuPELv4BqendQVOsyyJUZ5QUY2hw8RVCSYeGgz2hEK1
	 NfQuYsuwMYYB5XSBe370N8g/OQS+bPd1WeHaMV7cqScdQc6d3fMhaivulsYclAjIr5
	 0m5dj43Ffmmtg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 651EC60B5A;
	Thu, 10 Dec 2026 16:53:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 621C0317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4814E605DB
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9hCQjiEJKhzI for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 14:42:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3110F605D0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=cw68m48m; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=PfSlEHFp
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3110F605D0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:47 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BACmkFA3900564
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 wzts40HkgAVSDHvZeWJ+qMwB4fu8vndS+Z8F00Knhc0=; b=cw68m48mpV/oD+64
 HiOelMsKTF2NF/spPzgvDv0tRSbtqwckA3Ds+pEXdIxWgkPHSs5rmTde+nHgedgw
 huXI8i3dxRcgNWkB/doL0AqDatuigl2cmg52xz6DDB5hYyu39ZmU2CCfXu2f26kH
 ii+2zMKkh+iFhL6pD+Usanpr3X0zDSoEepmwwaWZf3I3HXrDBj5fPHpvEWbtKal1
 VuUzTgkeTPh4rX+HSbFxVE9q5hwARycL4pmtj9rYkPxqYh8l0UqitArlyH5VobYH
 +tIxH/FEKq0kHwbcFHm6M26vupl1kRnPhOFkIXONz0NYyJl3C/a85zeN+df3b3h0
 /L5phQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjhmuq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:45 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-3838b531addso282066eec.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 06:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796913765; x=1797518565;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wzts40HkgAVSDHvZeWJ+qMwB4fu8vndS+Z8F00Knhc0=;
 b=PfSlEHFpZDxTWN6gRTq1sNFSSwQqBlYpxdonTztFtW9fwNy2pUvzcUJBcsLhmtgqAU
 gVzc43HdgmB5C9W4l3R90OeZlO0LnnjcQgI+drsVUiIhkYwPcqSwWZavtEIGga2yO+Rh
 CTovidN94kAj84dGT8sDux2Ber4WQSbyN4KgiKP0ewVl1GE244DXLzEc/GEm4WwbGemO
 mVxfFLcPnkmMjhWc6p+Q6fw5Of8M3mXbuGZIe01HmRmcTocJEcE74Bo5FzbwaTDFlPHr
 5tOxygHsLxU+X1RbzUITfz1RtXTFuXGPh/aaalaVKlWj5/UoK9kTgeEYjseN2bD2cC+Q
 H81w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796913765; x=1797518565;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wzts40HkgAVSDHvZeWJ+qMwB4fu8vndS+Z8F00Knhc0=;
 b=ZzLrmQSTjUuhsN5IQGNNRVyJNTWX/BEWcMa/mi3/yS+X1UX68TsCaL5oyDBVnRK/Zk
 9xHym1wo/3lh5YkavBmFG3adR1gjQboC2nrngM88mrqdNVlzdjnpHIKCCKo3VgIz22fU
 kBxNOvVkUbjnT1JYdqCFdEfq5mHcIvgBkzMy85G9QKiO/UlyHvwyCVOXZ1Np6484T038
 stdz9O7Gb47+/YLvCQHR7PvgebwugMSB78rfrYMW5prkifgO7IqN3iUEZR3Issv3z8Nz
 mNchy06RTvD/cQwnL/FhpgV6U5bOC2dujGgJvsvkm89FgB2Q+SLqS7U3TpU/d6nU0GvM
 /p9w==
X-Gm-Message-State: AB4q+uGh5OSH3sCycNGRPs/YKZRckVh1qLMGuglWd0GF71jkcfj8UBgr
 sTYJSU2K1z6Gq/vtMPbxWyCsRXjIOsh3wiuxIWf9HzTUtWKTSUAT7pOT3N/V4Y/0pP+lAkA4aln
 2sSBOI6KrgF3FIdZEhcZSOruQxulrOohdOSCEkevwb/uOlHy1q8q73ihEpN+FsV9UABPmw1E=
X-Gm-Gg: AZFdTZeBja+s9RBx+bLaimkC+TI8eze+YxjdTIzi800f45x65wKOup37PPP+a7rchh4
 KgN3PbQwsiKK2SLBjZhIyYP6SPKPOy/qz9UiKwbLyUrUXOJdGWQoj2QAnZfgd6jnuo1QKOACqVr
 pEILN8/hjwZTZWsKRfZ/Tf+nWNxe4imM6Pl3ICTalia7VlpdEuPFHhgY/4LDODuXaPrxPcpgOeT
 2wIWJS6QkoRUVYEiQblY8AxwPlHxHqZkw+hwgjLbZA+mGvWfZ7wviBnQh5Qljqmof4tsukOfDEI
 ofRY7/KRSg76eQq7x3h9Ew5WQvo2ykGTc826B2pogWFEP2pY8E5laJiex+e6RsOVokh+SvT3icB
 0rJx/0w88B13oIEGx8XWVnj2eO1iYbLnG+CMF+BQ/UCCHoD+ieM0F7aaqlBrRV+QYdRYxb2z6Jy
 Sbradrpgrw10I=
X-Received: by 2002:a05:7301:10c2:b0:387:556f:93a6 with SMTP id
 5a478bee46e88-389bcc0bee8mr11710210eec.1.1796913764638; 
 Thu, 10 Dec 2026 06:42:44 -0800 (PST)
X-Received: by 2002:a05:7301:10c2:b0:387:556f:93a6 with SMTP id
 5a478bee46e88-389bcc0bee8mr11710103eec.1.1796913763805; 
 Thu, 10 Dec 2026 06:42:43 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.234.76])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befc8e83sm17714876eec.26.2026.12.10.06.42.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 06:42:43 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:42:15 +0000
Subject: [PATCH v4 4/5] ufs: core: wire MCQ into probe, operational setup,
 and command path
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-ufs-mcq-v4-4-65b56cb79cf3@oss.qualcomm.com>
References: <20261210-ufs-mcq-v4-0-65b56cb79cf3@oss.qualcomm.com>
In-Reply-To: <20261210-ufs-mcq-v4-0-65b56cb79cf3@oss.qualcomm.com>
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
X-Proofpoint-GUID: Pwd-FILTejETQmIrLMY9ahuW-GqsvAS6
X-Proofpoint-ORIG-GUID: Pwd-FILTejETQmIrLMY9ahuW-GqsvAS6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfX30vMHwfRn/r/
 mYStrPM4cR7pmsk0ro3ojwIxQUzOuzbKRyfYFmlmlR3IzLB4HAKw6RlezM0cbIaWdwiUSlfwJvM
 wJKb2zGtYs91d2OxdDnbUcuH/w3M+Hk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfXxTd5iR4d+ODY
 coVBRcVnkg/3ddoG8Z5uEKIySrS5r+kwptdd1AOi2w3CnwXgWWhOWmKzts/6umhn1gik84VZ4Es
 A9z5cq3ejnnyk7y9xBP1kCYgfGbBCxz3AGoGTPyK1sPy/9P9ra2Ym04cQz84CpzILaXPloVEr07
 majYKHbOaKtz+P2N0a7sJNZvb6drK0/dXnwVM5vqQA6ZRXOXKWMjzRljF92zlIy5/rs1WS+7FGo
 0hNaQxk51mvL2/MWhVENZfSgiRmeVzzg+kxAn5Faiu9KZ5NKXP1vLNoiVO2U2l5bxcvSOYJoO3+
 S2sv68o67aQlBQ4JbyG0AKBIXYqX9yqG3i9Uc2AQw+2tmiMI4i8+22WynHbEl4JPcTJ2mNyk4So
 w/OzL3m/1EqJfClU5Y6KIlV7+v7k/vkXyeChP+mz56vwvql+D8hLjtbckYM+YD9cFAWyIdz1cCY
 /6QjIDsxEpnUDu9+9tg==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1aba65 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouec130AJoygNlaUURN6KQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=JBHy7aT8qoMhAYvMQ38A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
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
 drivers/ufs/ufs-uclass.c | 71 ++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 65 insertions(+), 6 deletions(-)

diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index b922012b740..608fff1cd51 100644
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
@@ -467,15 +476,27 @@ static int ufshcd_make_hba_operational(struct ufs_hba *hba)
 	ufshcd_disable_intr_aggr(hba);
 
 	/* Configure UTRL and UTMRL base address registers */
-	ufshcd_writel(hba, lower_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utrdl))),
-		      REG_UTP_TRANSFER_REQ_LIST_BASE_L);
-	ufshcd_writel(hba, upper_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utrdl))),
-		      REG_UTP_TRANSFER_REQ_LIST_BASE_H);
+	if (!hba->mcq_enabled) {
+		/* In MCQ mode the SQ/CQ replace the UTRL */
+		dma_addr_t utrdl_dma_addr =
+			dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utrdl));
+
+		ufshcd_writel(hba, lower_32_bits(utrdl_dma_addr),
+			      REG_UTP_TRANSFER_REQ_LIST_BASE_L);
+		ufshcd_writel(hba, upper_32_bits(utrdl_dma_addr),
+			      REG_UTP_TRANSFER_REQ_LIST_BASE_H);
+	}
 	ufshcd_writel(hba, lower_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utmrdl))),
 		      REG_UTP_TASK_REQ_LIST_BASE_L);
 	ufshcd_writel(hba, upper_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utmrdl))),
 		      REG_UTP_TASK_REQ_LIST_BASE_H);
 
+	if (hba->mcq_enabled) {
+		err = ufshcd_mcq_make_operational(hba);
+		if (err)
+			goto out;
+	}
+
 	/*
 	 * Make sure base address and interrupt setup are updated before
 	 * enabling the run/stop registers below.
@@ -709,6 +730,9 @@ static int ufshcd_memory_alloc(struct ufs_hba *hba)
 		return -ENOMEM;
 	}
 
+	if (hba->mcq_enabled)
+		return ufshcd_mcq_alloc(hba);
+
 	return 0;
 }
 
@@ -915,6 +939,9 @@ static int ufshcd_send_command(struct ufs_hba *hba, unsigned int task_tag)
 	u32 intr_status;
 	u32 enabled_intr_status;
 
+	if (hba->mcq_enabled)
+		return ufshcd_mcq_send_command(hba);
+
 	ufshcd_writel(hba, 1 << task_tag, REG_UTP_TRANSFER_REQ_DOOR_BELL);
 
 	/* Make sure doorbell reg is updated before reading interrupt status */
@@ -964,6 +991,9 @@ static inline int ufshcd_get_tr_ocs(struct ufs_hba *hba)
 {
 	struct utp_transfer_req_desc *req_desc = hba->utrdl;
 
+	if (hba->mcq_enabled)
+		return ufshcd_mcq_get_tr_ocs(hba);
+
 	ufshcd_cache_invalidate(req_desc, sizeof(*req_desc));
 
 	return le32_to_cpu(req_desc->header.dword_2) & MASK_OCS;
@@ -2201,6 +2231,33 @@ static int ufs_start(struct ufs_hba *hba)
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
@@ -2243,6 +2300,8 @@ int ufshcd_probe(struct udevice *ufs_dev, struct ufs_hba_ops *hba_ops)
 	if (hba->quirks & UFSHCD_QUIRK_BROKEN_64BIT_ADDRESS)
 		hba->capabilities &= ~MASK_64_ADDRESSING_SUPPORT;
 
+	ufshcd_mcq_init(hba);
+
 	/* Get UFS version supported by the controller */
 	hba->version = ufshcd_get_ufs_version(hba);
 	if (hba->version != UFSHCI_VERSION_10 &&

-- 
2.53.0

