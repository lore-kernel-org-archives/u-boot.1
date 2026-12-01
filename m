Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645B9606A325
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 13:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vGjlOdMp;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p81qC0JU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CzOZEKdP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 39CCA608BA;
	Tue,  1 Dec 2026 13:15:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EUsO6D1QYBQ5; Tue,  1 Dec 2026 13:15:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 83230605D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796130907;
	b=mDW9aZcTgBw93ilrcI0YCdCtVrAbFcH0MBYJqvoGM0ceymhCrgYTj0pMGZBmJ2xg6l8J
	 qVzN4tXMxW6LQKLo/kafP2DeOo4eUX8HVSlGqgcVR0g8Few1lIUDakeb2Iu2nxuk4jwaE
	 9aPRwWv0/f+YDOwtNATPXxhrRSQZwC2NaIznxJygvZuZIs9g0rVndeSeqQnxiHeYu/8w9
	 0CCmSodBHfDFasb+Av33GUujJ/EphUTtp7H1ifOGZogxK3x4KPISpEFVAp3Z1hDvDV4PE
	 BnUOIj4eia9bsmcDv8yfUTkEa0vxFnp2pKPI9X2LbOmTbQt0lVZLsVTdzNsJhX7oTYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796130907;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:Date:Message-ID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ip5o+PNyzfbwmdD+wRKiiWxVmFRvWAjwqFu6ajfzpgU=;
	b=A0r0qgj4p04SvFNNdFpFlS+B22DfFI0sDpXtlBL1RT+9ZLqLlQrXetK6UHDlIvnmMYWD
	 oj3Las83mDoMA/fl84N8RxRcrKRpO3+DgIRaLDeT6IlFw/Ip4ynrl7e78W6X930DTbnSj
	 SxtxzrkJXSEdzROqXkFyZoBZHCn4L6GGKOpZ6mr5P14RaJ3NNv0qA+662lMrgrpDIFFT/
	 GEAE+c4E3eAVEyFDalltYUqKhJ6u9NZgp6qKMlNePkYf3dmWMH+DwyRiEbYrmn8PbygeM
	 XSkWwjEtle0P4EuqJtxmvOIjk4ayMVDZ6g4WRACFTB7wDkbKa6+1L5j3zAYaT9bseTw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p81qC0JU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CzOZEKdP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796130907;
	bh=Ip5o+PNyzfbwmdD+wRKiiWxVmFRvWAjwqFu6ajfzpgU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vGjlOdMpoEvs457fFCMBInnEXmnWJTDRsnFp90JUdy69X1wv3jufky8Aw73BnTaFU
	 GSyXV8xcBfaaxX24RvnIfYks7S+ZE1Fr7o4/DBF4whRNilkPqAutLCV3KfpD4l19Yv
	 yqjoHFeQKuH2muA1y16mNvZRQVagIHOUi4VgND+Aw3DOKnHHIFYWEn1zjs+Q3RPn5q
	 rYNbe6A/R/XftJM24LTPby8js89+Qm1CvmKP+x8aBVLA0QUK1kvSitjwkHs6/BxZkn
	 ZwPlknKPzEvq7DwKIPIleLw3C0Q7Y8mFNGKJOMr/fMKsHF+/64TBpVRpXwRUsMRHb/
	 EB1Guie0cbuSA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 83230605D9;
	Tue,  1 Dec 2026 13:15:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B15AC158
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 03:58:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 96BA560777
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 03:58:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i34Ej97e-MHs for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 03:58:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5751B60771
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=p81qC0JU; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=CzOZEKdP
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5751B60771
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 03:58:00 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B12L6M51239106
 for <u-boot@lists.u-boot-project.org>; Tue, 1 Dec 2026 03:57:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Ip5o+PNyzfbwmdD+wRKiiWxVmFRvWAjwqFu6ajfzpgU=; b=p81qC0JUWX7UAMMV
 3/A3h0eojp6sb4+GXceqk6V0HJXkw4z7f/1HqwzG8dPsCFMus6LjZTZfNYSU3Kvv
 JUXijTTDBm1NCJ4gN9c5GZ6oRdqsMgb97uPgJdpbXN2kNwAQrScoApr0zUGcDuqv
 Ih2Vmpb9r6Tj2/n3LBJSV1o92k5ku7xJ9zQGM7vimxDJ31WIrLFs4kvIG4VsSjf8
 Pu01RHQVxFvYcM3spdQ/pEGXnbfYhcXdGCHDxr3/bbOFd1AT0A6GSmaVaOn9WnLc
 rBSHhD9okh1C4R8iXLWwc3jyZtOCcAl9R6B4trLXJzCm1Besrz0X/vPmlFsKDITR
 HdO8dQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb609qx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 03:57:59 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b588f6fc0bso109073c88.0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 19:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796097479; x=1796702279;
 darn=lists.u-boot-project.org; 
 h=message-id:date:mime-version:content-transfer-encoding:content-type
 :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ip5o+PNyzfbwmdD+wRKiiWxVmFRvWAjwqFu6ajfzpgU=;
 b=CzOZEKdPLTEV1f0sQ29GgpVXPNdemm4JeJXGdN+VpKSqIVmu5jU43m3mtKbGH+3l1h
 U8sz+HHBQj64DCHpilvFw0FVFTZYlZRL81AoEQ2tBXHQg8mdC4O/R+MGD763vsQ0/dYL
 z2QKRjXBvWheo6tX4ys2kwopcTEQQ/BZow6lenYVXHxPUmSnNDVhMTgpdz/mVziSzhYh
 gOO+zFZ94dC/LhDs9UqOullgt6cZyrCWZA656N4jNKRNTnthS0fpP3uTf32zfz2nVHt3
 aDkEhW9qq7O06Uvvmaivmb7OnW/Py/EvwKMpdIgyLku7932LqeU18QAfMoHERT96wXdt
 nMVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796097479; x=1796702279;
 h=message-id:date:mime-version:content-transfer-encoding:content-type
 :references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ip5o+PNyzfbwmdD+wRKiiWxVmFRvWAjwqFu6ajfzpgU=;
 b=Fnkl/ISzOm2DBFXvpGgqQn8+4oH2P2ziRFp6upFkh2JL4906WU2E/nVL38tXUrPERD
 8giLaa4AKzDK6i93mGTCI2GQkUK9saEQukABz0xA9TTQhz5kfDTjdgKi/1sqocG4XTbO
 o3I/HGuo3Vh6HJAmbo80qCRopNRGM8ETII1uGFNXKPhKEygaJhQbmjyKtW3864RyGR3s
 omkK85tHNJazZFKrItP92BN2m54qrb8wFjkruqu3oh9dwEScvh+0mgGdVmbCQNPCcZBy
 TW58BRGcYJZUGauDr7erWQlFjEE9WWSql12RYU8EWs3vzuIqEmgoUbAccBRHBG+rlDF5
 zskg==
X-Gm-Message-State: APuU4Z8AetzsX4kR7WlVZa2bBBJQHxlhKIi/MiPduHEY/OJ7iHz7/kgD
 2mxakKqGOV9EAZBj1RuQ+dijo+KRMSTi6JQ42LvSbEUZh6fp+xBKRORClrMHBUE1jV1IVQsTtqi
 YX8xHCWAWpCS/ICq1hvmD4o9VZ7AvkNIaJE6Dy7R6tU8ayCgX3jv4+QSzv2KboZF40E5Jiv+EoX
 1ZODo=
X-Gm-Gg: AZFdTZfeOsHphPFOzDlz4/VHES3OUBtPN5QhWEVRw9P346nxkjO+Di7eE/uPspiUvV7
 N22rslsYiXZhlKXaKUVdMKlgdOzjMhd/jnV/6cgKDlpVQ6UErgnQqlAzwIpCi4l5LwBrw/7Dev0
 zy7hhYKGvfIWE05DMw6gtyjccAyXxi/G+voIcLS2fehEPO5fCVKuQLg2v3Dm/sW27aAWv+HkNPj
 pPaZo84nUVNeYRLdnP1bBlTbHWRmVP9XEFcMCvGp+6yaBClbjnm+33ExvqfzHsMExVS7Zu+xDKc
 l87t2X0NUShfD0nFQ6Hyqq8rbw8S6BdKVOUmp3rD4LEhIdHYF+KOpmWr3emoHM470YB6ayx2RQX
 2oA2Xau0kUt3jxo1e3fSG5UCWCP+TetfZHvwzM35964fnomqz/UOr4n9Y9r5IAzjba5D4AhHBrT
 GUJLdLaM63ecRH
X-Received: by 2002:a05:701b:4554:10b0:1b5:4596:8371 with SMTP id
 a92af1059eb24-1b5566e72c7mr50585961c88.0.1796097478804; 
 Mon, 30 Nov 2026 19:57:58 -0800 (PST)
X-Received: by 2002:a05:701b:4554:10b0:1b5:4596:8371 with SMTP id
 a92af1059eb24-1b5566e72c7mr50585933c88.0.1796097478317; 
 Mon, 30 Nov 2026 19:57:58 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.235.151])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b556829d31sm133295517c88.9.2026.11.30.19.57.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 19:57:57 -0800 (PST)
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
Subject: Re: [PATCH 2/4] ufs: add UFSHCI 4.0 Multi-Circular Queue (MCQ) driver
In-Reply-To: <64281e1b-411e-4ff0-9b2b-6ed9566440c9@linaro.org>
References: <20261129-ufs-mcq-v1-0-1a9552f4993e@oss.qualcomm.com>
 <20261129-ufs-mcq-v1-2-1a9552f4993e@oss.qualcomm.com>
 <64281e1b-411e-4ff0-9b2b-6ed9566440c9@linaro.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 03:57:49 +0000
Message-ID: <179609746994.2962945.11497587692619339498@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxNSBTYWx0ZWRfX0k1aseC/rPOe
 tBRqm0AtHiDvELBqKbER49J4q8lrC+FvN+tCZYoLVKs1p5Is+ajuYmBZZwTj7PrsXwb76eWN6U5
 a8a47Jmnk0oXHS1v12DtBT0J/9JcCC4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxNSBTYWx0ZWRfXxTmNwi6TstEv
 M28X3wHi+TR8Va777yxe/CsH80fzS5pjQau6omJMNiV0FsyWn+u2yGvP7xZeWcexlTeDKX0yQ/o
 Xr06gkMb1VppCSgco0I1nLcZXMRARv/aTbwR6fTtO85lMsQ+210QqFRukJ+WaYWl7pBi3A0+dQs
 z0TRfhZr20PCNCCKkF5RnC7np7Fr4Qgm5/S+CV1Ip06BX58baDxloXtwqw4iPduK2T/0//0aoq8
 GN2/pvffo5AJZP4dSnwC9YSnSF8+8CTreinQDOwiVg/SD7rYgjSoBuss0uiK060cdypxTlFP3wO
 QBmvjUh1HCf0fsC0rNQFr0Y97V34POevF8uIZ8j0SVbcwuAtWR6jz7v2VfiNgGy8qKwV9/K+SlV
 Vp69PkPwJ8ORkHbzw1tViwtRolQPYM6fQm88nJc7NrIOSpQCdSpmBgDehrJVjsiAqG2IIHgfSLD
 sPw3nNnTnktECIaX9bw==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0e45c7 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=rOb6YxiJjmgBbedM/95DcA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=b-VG9IaMDM7oI6pvB_4A:9 a=QEXdDO2ut3YA:10 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: xY8DpyXlCW2P74QzBOuA3g_wvAM4iW7y
X-Proofpoint-GUID: xY8DpyXlCW2P74QzBOuA3g_wvAM4iW7y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil,

On 11/30/26 17:40, Neil Armstrong wrote:
> On 11/29/26 10:09, Bhaskar Valaboju wrote:
>> +	hba->mcq_cqe_base = memalign(1024,
>> +				     ALIGN(sizeof(struct cq_entry) * hba->mcq_depth,
>> +					   ARCH_DMA_MINALIGN));
>> +	if (!hba->mcq_cqe_base) {
>> +		dev_err(hba->dev, "MCQ CQ ring allocation failed\n");
>
> Free mcq_sqe_base here.

Thanks, will fix in v2.

Thanks,
Bhaskar
