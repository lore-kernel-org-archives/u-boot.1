Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43149606A325
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 13:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mMQnoBIE;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bl16FtWp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RCghuUxU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DBDE760826;
	Tue,  1 Dec 2026 13:15:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zom39ZBR9nB0; Tue,  1 Dec 2026 13:15:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2F0FF608F8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796130911;
	b=iUP6nt2mD6FYU8lhyVHRYJwjMLtNYCNVZ5IuHDV2RaNrXqov4sE+uOZXvqU2KX+FlIT7
	 +toKnovL40OY9gl2+BL1PqinW4xfW3xqsnOhraypInqczrzfyvsG78mUhjxQzon07JMlm
	 CLZPH3yv2iMSzTzjF6QFhhqI7713XVW/PGuiJ0k49kFLFDaKMnxIgERVRN+kWpVcwloWy
	 LX5YgYolbE4QXGpfh3dF9YrvPrbyD1wTH9Rlewpo1umTyTBObYaJEJ9tlhehuTNgIvrjn
	 zSrE/1o2vKFPHphKYnhuiZv6rDCHXPYYy1rBiQdK+2gasfg2WQ2+43rgUvLBalyVE4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796130911;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:Date:Message-ID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=tHHSejlB12QGbniG8xY2LCCFhr0hLFKpb7YFD8MS1xU=;
	b=n7rDiL24EJWg+oWN2a9OAlu1abHuvJ4kUSxLXEOLhEiO5pCGdIM4o0MZZTV1Z6yoH0AQ
	 /ZSjjewhkYIdyw6+8iIbea2sCjoA0IN3Qg+Nc/HZDNFzDFF5jGOjzlubw+ncnuFfJ1kF6
	 /F45iu7eIF1qnzy0Z4YcQSSVEKhXuaLEiF9kAITuPG2by4gHipHeyYoFfIpf/51cRf3W2
	 IeBzWOMaNZHvSZnOwo78xtN6VR76eRKusgJf51ZVEKs5OSFvXmhGmdpOcVJEljJFHYT+v
	 tqdJMJIjpPuVtLH8XyYmOJgL8sxqLoQaPYMtXN6918hurmcgLLuEqxazeJ0+uhiwhyQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bl16FtWp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RCghuUxU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796130911;
	bh=tHHSejlB12QGbniG8xY2LCCFhr0hLFKpb7YFD8MS1xU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mMQnoBIEVyDseKygRwrNFHgaK41ZZ508uCJxLIC6CK8ovoGuyv/Vnrl6IqVvQ+qSj
	 Cn8nXD6OXmqiH+i44LH3+mFJexYg86pMpwBy36kOIlyCKSYqXDgu3eSr9ZzLFeZ8/t
	 9PymXIut/XiU6twsyJYYNLxgIwUYVAjpTuG54NdsSeefwBhxP5M9Uu+rsL14lXF79S
	 DiNzp+zFBHpfctyomki5rd3Bl3oFz/gNfBT507L55SorqKMuHUU8VcJItzo6DW86MY
	 O3DTQ9Jx6FBpC3O7LJooLjl7agKpSoD5jGP0TvgJhuD8rC/9mq0C7wCxQBoUhkvD1S
	 FJCOWU6rhM4uw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F0FF608F8;
	Tue,  1 Dec 2026 13:15:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7A2D4D1
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 03:58:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6BB2460777
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 03:58:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NCE_2GC0jApH for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 03:58:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 55CDE60771
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=bl16FtWp; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=RCghuUxU
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 55CDE60771
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 03:58:05 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B12L4TF3941597
 for <u-boot@lists.u-boot-project.org>; Tue, 1 Dec 2026 03:58:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 tHHSejlB12QGbniG8xY2LCCFhr0hLFKpb7YFD8MS1xU=; b=bl16FtWpt69eASd8
 iEDb5ghaW7SJeWzzPKs2vfCZ7SlZwEoi68M0+AmBdaaxRIMDZB0QOKZwCBB0Zc2x
 4hI21FsPy4hV2xKQ3rMMKWtVK9nczwNWqnxEWtN8NPfExFJ4lP8oIscDP9FPN1RU
 OeN5IvgIY7OlbNXKd8R625mkK/lXUaEMb5EQ6j/g+pH5jqxz+59ZSHb7AQY8nHiW
 siFIL4rPg6acwi1uc20BIMuDUhTGbpckxKzx2AYeZw9MRrN2a+G5FX6UGp98OHek
 4Up98kmvslZv7ElK8OJcQfUbQhxjsKf0Ccivp4g1n4GXW/GW2B0UaCaeGe4WE3SP
 XRNJRw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfvgeq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 03:58:05 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-386c4e8b81eso645885eec.3
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 19:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796097485; x=1796702285;
 darn=lists.u-boot-project.org; 
 h=message-id:date:mime-version:content-transfer-encoding:content-type
 :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tHHSejlB12QGbniG8xY2LCCFhr0hLFKpb7YFD8MS1xU=;
 b=RCghuUxUBoUPdaLjgVrVL2kANTKV0n00lfAKkEkVRs0X+5jyabtwhcB6CDZXGXcOJV
 LbN8wRIRiWfIRGO9HF9i734l/jybjOjvCB0HKBwpUb/U8QzrrhOwnLmLQFHb9iy2AWaY
 yMPL5GtAYRDGRtYfyq/l2dOCvNow2a7NS880DQ8d69MkRCzpPn5r1JwX7anV3NYCj/P1
 BvX3p+jTnR8rI+HSAyolB/b3/WvTPnS5K0qEsatZjH/kJLVpvM2gdZ59TOP4bVmm4gKX
 9e/rqk4BAd5xrdUns55ueV0sFnKILURSGUuHRomvHG5UHY8vIoxrb07FO0W27IuzNb7e
 a6Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796097485; x=1796702285;
 h=message-id:date:mime-version:content-transfer-encoding:content-type
 :references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tHHSejlB12QGbniG8xY2LCCFhr0hLFKpb7YFD8MS1xU=;
 b=dBbszoSgBvhoIzBD3juJQjdhyDgH2/cW+vI/5vT7egLjP4fPHU0Nwsy1qql4a9a18L
 dx24XccU0OdzlWLxnRm2tR12XVfz/O75ncH34hOoGjb+SPJWLDbPRpDDYK+wamEOED71
 o4ibJyorxo/mVK3CTdfwM0DP8URiJB2m9MZxxofSjMJyJQXxFDmLRPrkOpJ6xJTcvhwz
 CL9O3TqKnA96vjgt2a2bZZQQsWi35YC+gegaqS0L+euL7qyQLfdpQcOpSnp7ZOE904Jj
 /nWAUIH9g8m95deBK+c3oimwRPSXOzkQ9/lG9Hv8DoB4rFEh/fbdWUSQePNTQN7lucp/
 2gGg==
X-Gm-Message-State: APuU4Z9uyU0egEyvxXG6R8fo5WRkr69ntMVCJx/xftc4GZZjjZOWgArr
 Yh65ouK6NvHSel+OWhHNGUrONyBkENpmQS+6tH8gceS4RWVSnlS/30vqbPFvX+Lz7RT770CDame
 GiAYEK9szokxUcnSkY9bAlIaVYoY/2zQqfeieHFHfs/srM6qboPLKUL9nMpvpNmcZJNW+O8g=
X-Gm-Gg: AZFdTZffjEipSaQ0V/LUPtleBZ3TaiGmzZ0E/3jtVQWWDBJYuL5fuLKuBZvff31nSHR
 au3oIAvYsSNM9vGFBcXLa8xgQP68Yh7YNS2GXJGWY4FmScFj79PKAbjU73So0v6W41authHXiqN
 nQ32vh4uLEgzmlsGG+H5stlTt7sQQ+ZMbYoQkO/jQWoEvFeWZLRjC8w1C4EpjD+8nhDsw4+i24v
 o8Ptdq+sVJHsr3KR1wXQS/UiOBX8ceur1L+LbgpdIB98k9EFPJPEbCLVkTsehpi1tTJZpUi7YJa
 BIO6eysAfxLHaAhMbqH5k/jU3f46A2GgtdTQxYasMgHKw+eNp00/ADc40kZ0kgKdZPYiu4XAdoe
 O3wuDwkF5m3G64uecaD8+VGkF96FDdXb//flS6Hw0Bq+RdK9QUUR4sXRK2nqSBWaF6IP1vrA8ZY
 6jb8Wx3i8BPoMb
X-Received: by 2002:a05:7023:a5b:10b0:147:d430:7322 with SMTP id
 a92af1059eb24-1b556850746mr49611862c88.1.1796097484605; 
 Mon, 30 Nov 2026 19:58:04 -0800 (PST)
X-Received: by 2002:a05:7023:a5b:10b0:147:d430:7322 with SMTP id
 a92af1059eb24-1b556850746mr49611817c88.1.1796097483984; 
 Mon, 30 Nov 2026 19:58:03 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.235.151])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b556829d31sm133295517c88.9.2026.11.30.19.57.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 19:58:03 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io, Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Macpaul Lin <macpaul.lin@mediatek.com>,
 =?utf-8?q?=C5=81ukasz?= Majewski <lukma@nabladev.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Federico Amedeo Izzo <federico@izzo.pro>
Subject: Re: [PATCH 3/4] ufs: core: wire MCQ into probe, operational setup,
 and command path
In-Reply-To: <b6b0089b-4fc1-439e-81c1-0c9480302cfb@linaro.org>
References: <20261129-ufs-mcq-v1-0-1a9552f4993e@oss.qualcomm.com>
 <20261129-ufs-mcq-v1-3-1a9552f4993e@oss.qualcomm.com>
 <b6b0089b-4fc1-439e-81c1-0c9480302cfb@linaro.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 03:57:49 +0000
Message-ID: <179609746995.2962945.378545396708390676@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxNSBTYWx0ZWRfX/uNGRH3lAy3o
 9PkOlIbABDyaq2In4nxRgpcQvwjmMGWWuzTdgqNpnOQxhA5VmmnZ77TzOFEE6ivBaLp9UUb9E5n
 qCGtNWjbYbirAX1HDTDoZhm+3hK4GlY=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0e45cd cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=rOb6YxiJjmgBbedM/95DcA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=xlPe3ghB_LJ9BhAgVucA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: lCZ4x7aA7gc3v9Bam5cQx0y1Ha0N4x9d
X-Proofpoint-GUID: lCZ4x7aA7gc3v9Bam5cQx0y1Ha0N4x9d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxNSBTYWx0ZWRfX8HfxU7nkhLtv
 ABVIV2ZhLvWIcdZ2iakcw2bCNpIRvxXy74vW3eBDS0MyFOJ/j+3cy2B0BHGzeNld48SSSEyfjNn
 mGzz6rTrvKIdkhUuMUE0X2EJn/DPN4d3s/jUho0TFujjX9rSnRDz8XK+fQ8+VpqOWcZjj77ZPQc
 aFmSiLyAAB7apdAgKoxXoQlELopktbqh+//k0sSklY8WtDMrnSwe/qcRKNeGka7XsopZnYYjNOW
 +M4WwtkZk0tl5w5ONFKeHrrpOl5K+zLFfLN7VVKn/n8izf29tl1qxZHvO/yLUh57r8bq0ALo+OZ
 Wc9R9D9nxwNxp8ipCsh498J9AQbtk3AstoxkTG+7YkI08qiuSvYz99KxK3pTUVoTIJmmqqtDyoZ
 SIJlRUbbpbM7bOCM96VqB9Sltft6kPS43I8IKFPpY5TCnjR1fXtaUxtBDKXt+hChaT9uIGQ2TWz
 d7veboI8I7Tb52TySLw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010015
X-Mailman-Approved-At: Tue, 01 Dec 2026 13:15:07 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil,

On 11/30/26 17:39, Neil Armstrong wrote:
> On 11/29/26 10:09, Bhaskar Valaboju wrote:
>> +	bool mcq_capable = ufshcd_mcq_capable(hba);
>> +	bool mcq_enabled_dt = dev_read_bool(ufs_dev, "enable-mcq");
>
> Please detect it like Linux does, do not add a U-Boot specific property
> and follow the linux bindings.

Agreed. In v2 the "enable-mcq" property and its doc are dropped. MCQ
is used when the controller advertises MCQ support in its capabilities
register and the vendor glue can locate the MCQ register banks; for
Qualcomm that means the "mcq" reg region from the existing
qcom,sm8650-ufshc binding. Otherwise the core keeps using SDB.

Thanks,
Bhaskar
