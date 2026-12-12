Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D892606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 03:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dDkn1QSr;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X5aDuDt2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T3Jio2ti
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5E52460B7C;
	Sat, 12 Dec 2026 03:57:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S9RjYsNFM-RI; Sat, 12 Dec 2026 03:57:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 350FA60B8B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797047856;
	b=k2ES+CobqbICEmJEvDgAtS2ylYhC29BfgJH8fXpSNH8PlQkW4xl/I/8xao+WS2u4BWiB
	 CB96uFDYDVHjGPWCGbINXJ0Iq4Q7A8qKpwx+4+/CfnnyrnDOA5YewKqScESdP9jeTR4j8
	 0JfYQGm4k4YbFeT+XylKSWQKqvPNoUBAtM2T6Knw9xiJ7qDs2vXRPaVo6P7Lo3usoJinS
	 r5sPWiVnXiTQSOSnXwmfowRZUwYIkNnCy33aegmxft826zdg7lTIkCf7QGjhSiUyXeUJ6
	 SZJCOMZmaGMi8Aij73x4Ptubt0qLfCwBx2cexKJIfPh3bDdfRc6TsswccThNcKuhE/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797047856;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bo523rw5V8bCLRWs4eA8MHcBm0tbMHKSHJySEgdFsec=;
	b=W6qFzI35I8XKOjG6+SsaNYkN7jchyZFK+4m3/hTppN/6wjAVuOQ2+hVyUEQrGW6NuNXH
	 BMP3s7A8K7kSvznVeRLi5ctHbD29GXNSP/3vskiPnG3IFoJG5Xy0ZYFUcgkRRloym4L1/
	 WO1f533MTRBedPXoeKh21hizfN/MFO8qSDJcRn769u6MQPxSwVrq23FmXUT9as7gIo68e
	 mfwRYACVT+dTI3Xlrt8xrPoaEAZrmsqRvNau7GFOy+U9HsriQdfd371KRNN+kLn7cdY2K
	 /KPyfJOPTRXLjcykOvVoxVlI6gSj5PLNq/MDtqr8+hw1a0+esZrn5BfMhAxspJBzZGQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797047856;
	bh=bo523rw5V8bCLRWs4eA8MHcBm0tbMHKSHJySEgdFsec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dDkn1QSrDAIJLgPcSptk2yqvZcUMNv6nr3cLh/ab+PpUSCAqd9AeJakrnOYuQ2Af+
	 wNnk31K1fr8RvHRHkw0kdNs9N52HO2h7tRphfP49D9K5BaRULHQXmNv2/k8Vgze/Jm
	 7ZkIXZV0XaSTkDFmoQgLZ7bZGK/0XzgHuYk8RDd2G6S1epbB9iyoF01AeQZ3AzUCgn
	 TvwhobAsOmSqKykiQwqP72n46J4d79rzonCHPk37pjZWzjEQEiPkzne9n7UT7m3GA9
	 wX/6sGceyQTOkQvoMAxC6zgJylUmI+H9T2qZDbyzS+9L8HUr5KkVNQo3wgWdFIadAo
	 FWtewmq0guRvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 350FA60B8B;
	Sat, 12 Dec 2026 03:57:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 914F5364
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 77BC04007C
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sUC3Bn-SJfPI for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 03:57:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A83B340173
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=urvashi.sharma@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=X5aDuDt2; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=T3Jio2ti
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A83B340173
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:32 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC2Bmuh2530116
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=bo523rw5V8b
 CLRWs4eA8MHcBm0tbMHKSHJySEgdFsec=; b=X5aDuDt2RV0bEUGqHYBCwd21xrH
 Yhk80ECD1OOcBoGO4j6Zv5gnibZ3KVdUiS7H/WPUEqB9fYzIZgfLJI/Q2V2Quqq5
 ggTGvMCBwPEV6ZuPoUu9JY9BQZdRaWM1ctr6qlqzu8iillk+caQKC0eU1WR/2CQC
 G1CTjv9ysgr8dLyMX3erjPeQQze+65WUdvAnSPrrH8daNK7wkfDREkc6MHi5TdJ9
 jRli/DaLASI71AQAK9TykZangX+Muvt5IPoQlydgK2ltpDBx6wHCF/cOLu7uOoJT
 Qp+oNwSLu+KJxfnePfWOum8qWouJMeo4/0iTqzMTFVHp9zembzlnq/xuArw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgw96g7xr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:30 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-341eff9e381so3325160eec.1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:57:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797047850; x=1797652650;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bo523rw5V8bCLRWs4eA8MHcBm0tbMHKSHJySEgdFsec=;
 b=T3Jio2tirfkwVANUjKyHvZXqsuXvERF8S2vz3gMnAExS50hHgZ36KTP1JGAO6dypIT
 bl39uUitTTiB1GbcjIZgK4MjFHuA7dyFPCB3qWJGwjhjZ+l8Xlzw3UJ01613B4rd4xJG
 gGcWAd+GJ5qeXbRXJKKkURYI1TXCSETifvg5fCJjb2v8mxODEwS3QRWc5dHiSg+tGZ2x
 TrvGFC8QMJVkemRpboM2NzwEwGvH30lr8mYHWNp8Rr/Xyscec/7ip8n2lJFGlOOpqROm
 +CR6zAZpNqj5VQmR+eegXPsc3dFlw3qT9+PcfGQNCNJLkhsINRvmPzojbAAAq4GSoqrP
 4iGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797047850; x=1797652650;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bo523rw5V8bCLRWs4eA8MHcBm0tbMHKSHJySEgdFsec=;
 b=lBQ81QDiWPJFDKOaKLd4CFOiudCEcxlbgAdcxiCl6IG9rxpPc39KqzMhbjkdoK378s
 cqS4dqgGlqyCMHHNaaXYdjKQGIIvOGHnuqPA22LXbFoQB+PWFJ3qHIqbyLRrfGyI5UL1
 Swu42HOZZWLUNSnWkIdGBDi6KigNUV3mygndVaxsKW0bZT7LJgJ8rSK/r50vTnFU9Z63
 0G/gCt4b8p/mSasFlzihpF03cRLh0GLmRj9vstTtVTqT5z3xNz8COdDQtMeh/GQKZdyF
 6dKyX7OFj/uKY9LBp2yZ3Q2aOxcBYuiA/4EGMvDpnGcstEP5meUkvU7jfM1PBMbenE5e
 OQIA==
X-Gm-Message-State: APuU4Z/RWcMZx4XYCmGE5CfCojduDegoVUdHLXi/gWr6aPLKRlWo5jAu
 rTS9l0gWbfnt0jUktdYJUOkj6bw1J8BiuMdkiiM1CLPMHHR8fQM5Ci/N9NvRWf7VVsSHKAaZ6ia
 l4iX51ljQHoc9J8clgAy9+SMtKlzDOaElE+v91wZPjLxxtXJznoCJsNe7c4lOcamiaUsJfB2ibO
 1kd6w=
X-Gm-Gg: AZFdTZeN8tJiFrMVjYIkurf6fMNG/ZS53RprO/FbJPw08B8KuKKzWpovrE9TfcMaoDw
 f7+2sXx/kK2/WjwD0t/Hntr/PTsph9glCocjjmB1Wlm5B/6oqlv/U/EK/TcYk3xxpyc3gktPGjN
 CEbuxZkiWVDWXy78a3aWcYDAoiJn/c7rXH4ngEtGeh4NCUNu7tBcdZiAs1sCLH9cjWq4YRMKeK/
 C+K47AxAzurSufCpdnBvEVIx6uAecE2TVR0jvk/FMN+YGKEfxIhAxM1zVSXIL6CWMhQ30oXu6Bo
 OukuabH3dPtxe+E+xwFk67kN0LOUHnoeBBNFc4IDOR0CpXOwYVYQc9azLZQ7RACtvnCRkt6ByQL
 4cnIAa8DLvqNLTnNchuDUtNtbwO9QUfJ02ULNSIo8/ZxnwOzrcFCtGjXpJxmSzNVdhwfk9DNZk9
 MrZDeTDNl+6S9jdRKyL5uAFRRXE3WzFg==
X-Received: by 2002:a05:701b:451c:10b0:1b5:cae0:473c with SMTP id
 a92af1059eb24-1b614dfcc7emr3104688c88.33.1797047849846; 
 Fri, 11 Dec 2026 19:57:29 -0800 (PST)
X-Received: by 2002:a05:701b:451c:10b0:1b5:cae0:473c with SMTP id
 a92af1059eb24-1b614dfcc7emr3104670c88.33.1797047849250; 
 Fri, 11 Dec 2026 19:57:29 -0800 (PST)
Received: from hu-urvashis-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b622068289sm1992282c88.1.2026.12.11.19.57.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 19:57:28 -0800 (PST)
From: Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Digant Shah <digant.shah@oss.qualcomm.com>,
 Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Subject: [RFC PATCH 2/3] scsi: add scatter-gather read support
Date: Fri, 11 Dec 2026 19:57:18 -0800
Message-Id: <20261212035719.878297-3-urvashi.sharma@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212035719.878297-1-urvashi.sharma@oss.qualcomm.com>
References: <20261212035719.878297-1-urvashi.sharma@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=SqQFe/O0 c=1 sm=1 tr=0 ts=6b1cc62a cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=hgz93KCdH4gNym2xaPUA:9 a=O8hF6Hzn-FEA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: JFlNhc12NJff-fmZAAxjSBIpZVRhujrv
X-Proofpoint-ORIG-GUID: JFlNhc12NJff-fmZAAxjSBIpZVRhujrv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAxNSBTYWx0ZWRfX5ltftaVnv07K
 /VKar0JW7K1RVmW+AenI5OtO0+sXVBSVYW3ETdcvp8+AsinayReRqhF7i5bWZhv0SpzpCx0dv94
 Bvm8XYXh0VscKPpJ4kwmlw6x65chDmw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAxNSBTYWx0ZWRfX59qF3USGcRUS
 k1wPHbWbR81vQDMaXJH+Z1/ewoQxjo5+1YcWh7xvcvGiMz+1zaak6CFiuPZD2AkK2aQzoEG7wPH
 //9Iw003PrGek9DIpWiaXi4AT/lCJPrK5ZbCq226jGzipvmTECyX7/fdaggRM7f9RmKSb6HDd+0
 H+uKOtU03bEUGluFo+HQ7ab+OWzRxpS0B0+YUb65rKEdod2zBbTq/4jpko8pFa9/5fpby/xC5D4
 eVwHD5Sp8InSUvMJIz4SglFWU1a3oTMT9HJbG/Qkmh4rI42WqlW8kY9/8K3rpAHo0gdH2oOyfXW
 BbXpG0gS8TQprifR6qf+OKEuMVW2jBp3XB+w2h62gbb5wXYu+11gzV5N/PYgO5arPDN+GvI2vxi
 LQVQ2SVQIvDNxp4vhWcfSyUOxyJEYr6VB4eEzLY29H0YtvQ7J4NH4Y9ovvRx0GfHIGyqI2yRwMD
 UEhzcZj6kERnT+nSwGA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120015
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

Implement the block uclass read_sg() operation for SCSI devices, so a
list of destination buffers can be filled by a single READ command
rather than one command per buffer.

struct scsi_cmd gains an sgl member which is used in place of pdata
when set, leaving the existing single-buffer path untouched. Whether a
controller can handle such a request is not something the SCSI layer
can tell on its own, so struct scsi_plat gains an sg_supported flag
for the parent driver to set; scsi_read_sg() returns -ENOSYS when it
is clear and the block uclass then falls back to single reads.

The request is also rejected with -EOPNOTSUPP when it exceeds the
controller limit from max_bytes_per_req, or when the block count does
not fit the 16-bit transfer length of READ(10) and READ(16) is not
available.

Signed-off-by: Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>
---
 drivers/scsi/scsi.c | 58 +++++++++++++++++++++++++++++++++++++++++++++
 include/scsi.h      |  6 +++++
 2 files changed, 64 insertions(+)

diff --git a/drivers/scsi/scsi.c b/drivers/scsi/scsi.c
index 50e7d749921..39c6456e863 100644
--- a/drivers/scsi/scsi.c
+++ b/drivers/scsi/scsi.c
@@ -232,6 +232,61 @@ static ulong scsi_read(struct udevice *dev, lbaint_t blknr, lbaint_t blkcnt,
 	return blkcnt;
 }
 
+#if IS_ENABLED(CONFIG_BLK_SCATTER_GATHER_READ)
+static ulong scsi_read_sg(struct udevice *dev, lbaint_t blknr,
+			  lbaint_t blkcnt, struct blk_sg_list *sgl)
+{
+	struct blk_desc *block_dev = dev_get_uclass_plat(dev);
+	struct udevice *bdev = dev->parent;
+	struct scsi_plat *uc_plat = dev_get_uclass_plat(bdev);
+	struct scsi_cmd *pccb = (struct scsi_cmd *)&tempccb;
+	lbaint_t max_blks;
+	int ret;
+
+	if (!uc_plat->sg_supported)
+		return -ENOSYS;
+
+	if (uc_plat->max_bytes_per_req)
+		max_blks = uc_plat->max_bytes_per_req / block_dev->blksz;
+	else
+		max_blks = SCSI_MAX_BLK;
+	if (blkcnt > max_blks)
+		return -EOPNOTSUPP;
+
+	/* READ(10) only has a 16-bit transfer length */
+	if (blkcnt > SCSI_MAX_BLK &&
+	    (!IS_ENABLED(CONFIG_SYS_64BIT_LBA) || blknr <= SCSI_LBA48_READ))
+		return -EOPNOTSUPP;
+
+	/* Setup device */
+	pccb->target = block_dev->target;
+	pccb->lun = block_dev->lun;
+	pccb->pdata = NULL;
+	pccb->datalen = block_dev->blksz * blkcnt;
+	pccb->dma_dir = DMA_FROM_DEVICE;
+	pccb->sgl = sgl;
+
+	debug("\n%s: dev %d startblk " LBAF ", blkcnt " LBAF " sgcount %u\n",
+	      __func__, block_dev->devnum, blknr, blkcnt, sgl->count);
+#ifdef CONFIG_SYS_64BIT_LBA
+	if (blknr > SCSI_LBA48_READ)
+		scsi_setup_read16(pccb, blknr, blkcnt);
+	else
+#endif
+		scsi_setup_read_ext(pccb, blknr, blkcnt);
+
+	ret = scsi_exec(bdev, pccb);
+	pccb->sgl = NULL;
+	if (ret) {
+		if (ret != -EOPNOTSUPP)
+			scsi_print_error(pccb);
+		return ret;
+	}
+
+	return blkcnt;
+}
+#endif	/* CONFIG_BLK_SCATTER_GATHER_READ */
+
 /*******************************************************************************
  * scsi_write
  */
@@ -675,6 +730,9 @@ int scsi_scan(bool verbose)
 
 static const struct blk_ops scsi_blk_ops = {
 	.read	= scsi_read,
+#if IS_ENABLED(CONFIG_BLK_SCATTER_GATHER_READ)
+	.read_sg	= scsi_read_sg,
+#endif	/* CONFIG_BLK_SCATTER_GATHER_READ */
 	.write	= scsi_write,
 	.erase  = scsi_erase,
 #if IS_ENABLED(CONFIG_BOUNCE_BUFFER)
diff --git a/include/scsi.h b/include/scsi.h
index 2520a8b8fe6..06a44d04fdc 100644
--- a/include/scsi.h
+++ b/include/scsi.h
@@ -13,6 +13,8 @@
 
 struct udevice;
 
+struct blk_sg_list;
+
 /**
  * struct scsi_cmd - information about a SCSI command to be processed
  *
@@ -33,6 +35,7 @@ struct udevice;
  * @trans_bytes: tranfered bytes
  * @priv: Private value
  * @dma_dir: Direction of data structure
+ * @sgl: Scatter-gather list, used instead of @pdata when set
  */
 struct scsi_cmd {
 	unsigned char cmd[16];
@@ -54,6 +57,7 @@ struct scsi_cmd {
 
 	unsigned int priv;
 	enum dma_data_direction dma_dir;
+	struct blk_sg_list *sgl;
 };
 
 /*-----------------------------------------------------------
@@ -269,12 +273,14 @@ struct __packed scsi_write10_req {
  * @max_lun: Maximum number of logical units
  * @max_id: Maximum number of target ids
  * @max_bytes_per_req: Maximum number of bytes per read/write request
+ * @sg_supported: true if the controller supports scatter-gather reads
  */
 struct scsi_plat {
 	unsigned long base;
 	unsigned long max_lun;
 	unsigned long max_id;
 	unsigned long max_bytes_per_req;
+	bool sg_supported;
 };
 
 /* Operations for SCSI */
-- 
2.34.1

