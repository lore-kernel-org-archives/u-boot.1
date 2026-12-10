Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DBF606A323
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nabDvl+c;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T/7hRaoc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WWAlZgBC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EE98981F80;
	Thu, 10 Dec 2026 11:50:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wLo_8626ENHM; Thu, 10 Dec 2026 11:50:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 41EA781E87
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796903434;
	b=pfc+La26CEQkR4Vbgmo9OQEd96lHI09luDhHXOWKU/ea6AlsUCyViCE9vd5Y3rv6kVZW
	 nZi6qOY0ahapR5hq9oyG2fxcj2gz2Bsw6gLAjAvJxNMHdvZ+UBDQEWh/TFFK3kmZiaxvI
	 y/xmughf6pEkFYAy/3dEFeMi7JLpYCOp1okzfhghmefpg/2Q5kr0P/pTMq27sYsvbyXAH
	 nh6dwyzf2cbP5QMNdrppNbm/YrrRBFXlFNv4ieQzrz9d+EoVkYUe1zaHH4c/HOHBPQiVy
	 t/KsEO4xox2GEkJ6/kPYruh+zGyP+6a7zJvYVytCw4afuOfTX6kDtVzZ7p/Hyx8ZhgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903434;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9aNrK92MJ5mRWwxePtD1PG7p3CMY3dym9/MSgyXSI9o=;
	b=VM51/Fs7s1keKx7gMaJIY6ZdfNNZG+hPSnU/nBRzEmDijX7KDOAjzvr5N70FiFrQUABZ
	 lQ/i9tz8CHtbEVA8JVhgHbjHunwvS0QmbytoYIaazst1qsqX+MFp71wkzMLpToSlHXg5B
	 wrMLQEVesYxxbp4AkMJTQW5BFQPPiQMpTEqtCG2G92El9W7yd/VGSXiUibAAEu32lQTM8
	 8kTP3Jo2wPr0LEpNk6WE5VTLHn3PbkRDV3j0OiKDVu1QxdJ87HPEWmGZeF46cF3wVIqyi
	 IqepXfDPYNKMhC++uXTkdyZWkcvYQ2gJrMy61DpkYVieAmtIehu47lsJelTdpAjKgEw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796903434;
	bh=9aNrK92MJ5mRWwxePtD1PG7p3CMY3dym9/MSgyXSI9o=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=nabDvl+cjXNSC8F2cokMKMvzrIsuEshFy87Ry+9cWVDwl0VpuTYJVrkUTlahP1gcz
	 HhCp6SfD6rLPNWVbvaHlOnttLhmS4giry3MDR4TprP1n73qxYTdL5trP4gfWGBxalB
	 IcfR/I2FQk60N73In49nfqeI/IdMgsVNCuhMc+b/ZdaZiBAA1fawdTp0Gg4lQkO3d3
	 c9mWTV+/HbOMeOoJcgNYOxyfOYVGegsIuBBGLzSR9cIU1aqtKymsMSPAc5I3ujJnfr
	 qY5oDfTRYH3FFHYpCGyKYybOBi7SR/AxTbDd2QU488Qq6CTCBPNa5EojvmgEKtiSNy
	 KfcVu8uKrwGRg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 41EA781E87;
	Thu, 10 Dec 2026 11:50:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6CBE2762
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:50:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 52666605F3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:50:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ig_MsyHDOAHb for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:50:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 18F9C605E5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=T/7hRaoc; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=WWAlZgBC
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 18F9C605E5
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:50:30 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BA7NmoD097740
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:50:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=9aNrK92MJ5mRWwxePtD1PG7p3CMY3dym9/M
 SgyXSI9o=; b=T/7hRaocaGy0uKWXFwvKeJFVW3yuJfyTArjpTbsyq8pDVaXfkeV
 EzNrnYzsgIbfUv+iiUEz35HuWnXPUiR9+xKypan9QW5WEKZQnPB1krac2MjgsE3D
 a/sv6a4hOnUOImy8qvUpGyJS/mTxeaKeseMHnN0P4F2Y0NJn5LW93ZlZQh1r6NOB
 4mORHvNPqz15lrj5rl9JCgfLsfisnbpDFcVUv08R45s0VZfi8GCPrMijCu6dmgxe
 yQk2WkngFvDAADcIPuHr8BU+gFDXYOhi1Y/xlunNI0XeMtTc3bfVTUQ/qIR6eAwk
 V8xI9vgW9OvSXrA/5b9qxT02j7YTgXKkIcg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqngh0yv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:50:29 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso2856754eec.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 03:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796903428; x=1797508228;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9aNrK92MJ5mRWwxePtD1PG7p3CMY3dym9/MSgyXSI9o=;
 b=WWAlZgBCU8wowbYOA8wXv1YY0VZKmqJ2pdSyGFOPkBE1/QQ2NdfqmS9b2f3niwhRCE
 HSWY/VUeEr7rznnQHmKOs1xpGHirbYVmZxSqbGBtRlojFV9oZXeix6NqtuHYO5dh8owx
 pTM6m/aJNYIn0EOeEwXlv7zaKpYavWyxT3y+rlLYY6aO/uAfcm6XeISKuOz/xJHu+c5I
 9BNNMh5RF7kx9UbM8o8t6Kk2iBjQ/7OP6B5JaSw+JRjcbDsfQfd4K46VLwa9BWgVbNam
 K4rVttbfgqyikqXdCNLt6g4TVSY0Ru4460nmsimoBRXX6JF/oJIgrV3qS3xL4QIEd7cn
 vPng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796903428; x=1797508228;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9aNrK92MJ5mRWwxePtD1PG7p3CMY3dym9/MSgyXSI9o=;
 b=lmR97Lg9o6w1skhr/LIGkO6iJcYLEogGAOS4gejHwDID1QweXh97V7ttv3hC3fJy+Z
 kLgJFcjKc++5I8JGUdcBmd7kcR+09zA1bKPoQ5agotvAvBbqkiMHghXHeG16DwQHuTg1
 6G3xDioRI+WgGHYMDdap98MLJFP43Rc4tisTLqSn0cddOWPJazKpzJ1P1Xir3fTu1klW
 /Et48KxhvNRFdGhIwLxS67Rv9Z1bP5Iw0Jal5PRAznj/PtiFWJSe1TJm/fpq996l5aFA
 JbU82c4FaI3aKqk3XtSUarO4vsyjrz7PK+tGrZebOoK2MqHAvDg8r7T7C/UZ4x44dX1/
 4o3g==
X-Forwarded-Encrypted: i=1;
 AL+hErGySnxIdARWx9/epJDZI2uyQp5xWh4MXZ73cXMD+XYyHDVSd3mFXkXQmr7CwCNV37KleWPjjpk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHbx/xiGAUwFMZ/G3AMzKSnC7v7SLn/djM4qaJsCari/jt4yGQC
 erp6IOjz6hE35CHJpjUmsCfKidyWQ/bkb5TB+oVq3Q5Jgj47kjU9X0uaFImmplL4/nDj8o8qmby
 G5Igm9EL+nQbaoGg5gF8CnD2dAYJdarh/C0Vbrs/sQF/T0oOTyoCFkIJRD0G8MWmv63efTOhB4u
 iHpcI=
X-Gm-Gg: AZFdTZfaJmjtyeEtQLeFaLghODJ7e/BQqBcxg5FPWY7vFcJ3kxibI1gggLE0bertfkC
 yuMAWlCTSUEdezC3vaFqWeTksTLXCwxM5qzUKPhoXMy9dRODAWKCNZx8fArEvhhRj3TiXFmkbZQ
 wyFVMf9puje0Sz4BHHQmvr7jWp6gg1yjOBmcZ5ENh7swikkQ2JRwloz1WZkXzmlWxovXpS//oRq
 K89Cc7Ow98uxW7ItUv/OLu+0M3pnpcCxc8quKdUJFtnTaydO/jAKEHwEgDxqfqxfgr/yb4l5jUJ
 jXZitvecaCieBScFSu2wsKO2MUX/fLiZgHjVeZxlyCjpYeACY5JZcDBqebMFC0AAz0OQh7DZttf
 pYXr3ZO5Q5hbLH+/zShl++A+qSi/6dW2BkWOVM59xqLN0o31Oc7ZTzZ8OGNO/VdnlyGR4APgjtQ
 XEoOOzvVR2k8PjtMgxdvN255c4Gt6//f//dWsrDL3lGzlRLLVUrluF+Y3WzaLYFlE7ZHw=
X-Received: by 2002:a05:693c:8811:20b0:387:4814:2c64 with SMTP id
 5a478bee46e88-389bc5b62c9mr4959520eec.24.1796903428358; 
 Thu, 10 Dec 2026 03:50:28 -0800 (PST)
X-Received: by 2002:a05:693c:8811:20b0:387:4814:2c64 with SMTP id
 5a478bee46e88-389bc5b62c9mr4959493eec.24.1796903427848; 
 Thu, 10 Dec 2026 03:50:27 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef98d97sm19773312eec.18.2026.12.10.03.50.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 03:50:27 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, trini@konsulko.com,
 varadarajan.narayanan@oss.qualcomm.com, aswin.murugan@oss.qualcomm.com,
 balaji.selvanathan@oss.qualcomm.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v1] mmc: msm_sdhci: set f_min to 400 kHz
Date: Thu, 10 Dec 2026 17:20:17 +0530
Message-Id: <20261210115017.3929663-1-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: GeQBXMpdyIMTIqq6UYYJfyNVwYe2chip
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NiBTYWx0ZWRfX3hE8RAlDZCyz
 Gq8RwCBBvQ10FZj8EpQdNWMp66+T2dcQq6OfAgEKEuhoVXXcRiuwPEcuap+oXfWY1jAW+16LCe0
 iLSyGQgt8yXTEXPOAT/Qy9FZ2aRSo35xvfe5p2O81BicHLT9V8PElNYmDHyUxsXTdINSUx4ZlFo
 hiXrfOXKYnECJUJKvAtqckDpymO83f/KLyZCnvmxN6xDB45MqdLP7rN1UhsB+ZkFLxKVyShFmGH
 oWHwtpwlQFSYId57v2VQBlykw2Z+RNNCsxJWgduBTgSlSilrRN7v9PGiOW3QANMXVu132MBWj9f
 32ToNPzRDtl8zrS5d7HSgxxZ3KabqhqNA7GefXaowlztndxR8yFhmRkVYlCJkoR9qw1oRIePjd+
 +XWIbqO9+M+PNVoAId0pupi4wDrtnGryven1G1jF9hh+I+VOoWpuaQBrYJkGP9gj+xW2Hm3ozdr
 AKJgK6rsFoxcwucCMfA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NiBTYWx0ZWRfX/AbHq9780QEk
 +eYNQ7n5z7wgTY4GNibHtWjtOhZim7KiDJ9ghpVn/NOalSCPpLeKXs2DWdaMrPO8VNkj2h5C52f
 WOyLiGA0HQ8zThHfBxt6/6e65G5eV3E=
X-Proofpoint-GUID: GeQBXMpdyIMTIqq6UYYJfyNVwYe2chip
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a9205 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=XO9d2coYuI2e6JmubgcA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100046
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

Passing f_min = 0 to sdhci_setup_cfg() causes the SDHCI core to
derive the minimum clock from f_max / SDHCI_MAX_DIV_SPEC_300.

Qualcomm SDCC hardware requires a 100-400 kHz MCLK during card
identification. The derived clock can fall below this range,
increasing the latency of MCLK-domain register accesses and
causing SDHCI_CLOCK_CARD_EN to stall long enough to trigger a
Config NoC timeout on SDHCI_CLOCK_CONTROL.

Set f_min to 400 kHz explicitly. This matches Linux commit
80031bdeb764 ("mmc: sdhci-msm: Add get_min_clock() and
get_max_clock() callback"), which uses a fixed 400 kHz minimum
for Qualcomm SDHCI controllers.

Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
---
 drivers/mmc/msm_sdhci.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/msm_sdhci.c b/drivers/mmc/msm_sdhci.c
index 4d02e9b6cc6..95aa0bad4e0 100644
--- a/drivers/mmc/msm_sdhci.c
+++ b/drivers/mmc/msm_sdhci.c
@@ -38,6 +38,12 @@
 #define CORE_DLL_PDN		BIT(29)
 #define CORE_DLL_RST		BIT(30)
 
+/*
+ * Minimum SDCLK for card identification. The SDCC HPG requires MCLK to be
+ * 100-400 KHz during controller and system initialization.
+ */
+#define MSM_SDHCI_MIN_FREQ	400000
+
 #define MHZ(X) ((X) * 1000000UL)
 
 struct msm_sdhc_plat {
@@ -261,7 +267,7 @@ static int msm_sdc_probe(struct udevice *dev)
 	host->mmc = &plat->mmc;
 	host->mmc->dev = dev;
 	host->ops = &msm_sdhci_ops;
-	ret = sdhci_setup_cfg(&plat->cfg, host, 0, 0);
+	ret = sdhci_setup_cfg(&plat->cfg, host, 0, MSM_SDHCI_MIN_FREQ);
 	if (ret)
 		return ret;
 	host->mmc->priv = &prv->host;
-- 
2.34.1

