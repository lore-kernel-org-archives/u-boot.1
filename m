Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77A5606A684
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 11:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uWRQk+I4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AMXZI781;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NbkLDpPd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9D2C540A22;
	Thu,  3 Dec 2026 11:42:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZrkH6fQBiQlD; Thu,  3 Dec 2026 11:42:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F3FDD40A50
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796298160;
	b=rDLucI3Tmfe6uvYr4g3QderE+KY43AfRw12AIG2KU+mbd6ySfBdPQAaV+PwEqUVkP0mI
	 qJoTRMhwbmwmcvV7qmcBQ2BFDOs3d8CCAER3h048B/RHNva7H1sEPao/istnz+nJyhdrN
	 yQyg9IJSLA3P+JJOq1KmN9k58s1Xh6ao5u5qHA74SIR1Dq9+SRbqXhr10k9RbWC5yUXFC
	 GNSw9zjyio3eA+CjkPVQAbPdof4ix4a2UAyUYXTDSdBA5+kJstQgmSFD19Fk/9qpNYmys
	 xmDDduk/8rQbrklJen1WZQAJi0/VG1aZbzQeMVQAMzp20KTrMUUoIzYHardNW2rqPdg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796298160;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:X-Google-Original-From:To:
	 Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=PvdN1HtD5/u4YbKUzodjXwHv8pEPELkowuvniKcpaxA=;
	b=POlstMFM9s3Epf2UYExM85mcWS2wgmcgBPuiDqHdWiERUYVshla3m7tVJHYXpnNMnUU3
	 EBglMXVffyG4xxcFgXv16IKiyoxPgwOYLK4aL23HMrsvyPLEAh55YsAq2s7RaoAKVPdWC
	 ob2kTV4zFAHYXEVRhLbTj0NATxEbWfz9KBwhQ/W2yb0tCmQpEY8eomjeDLh/BNfjZG8oj
	 glXliiWz+yVPtaOG1e1A5kEFruwR8c7fGO/aeQquzljybPajNpOL+inrjpppyR2X8SOdW
	 C5N9SkWeSAkM6g6X/VFvcRGpWeWH1u1urWfczJULKwWvtS7We/Zpgmms9uYnBSFv34g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AMXZI781;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NbkLDpPd;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796298160;
	bh=PvdN1HtD5/u4YbKUzodjXwHv8pEPELkowuvniKcpaxA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uWRQk+I40JYjzIkzBBKPY7n6b1+mazODeyjzeBgyTlUu33MxnYH9a4RBKaaWDl5Wz
	 QHoKUgUezDr6zltypxF05lYqajsMTT6I7hfJXYAJlSXdUci8POaKdwENGP+7nH0NJd
	 DOOw/2kl8qjW07kGz+EN2KSNJjlK1gjlx4Q81QoBoIpoySlDmWlLrWRJeCSbVHEoDd
	 Fuu2f9eWgXUlJYNDzQwRs5ObNNcIx4uMc1CfLpHXI/kBjP83T/pO0fOG96zG0rsBkb
	 KKnew+sHej2lfNZZgSKPCWJfXDLu7MMcWOIyfqGc66U/TK9TQlRhkcFxGv7WwFMOKP
	 l4O2hwRvSoorQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F3FDD40A50;
	Thu,  3 Dec 2026 11:42:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 928E82C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 11:42:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7888940A22
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 11:42:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zf6wf_IuPgX7 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 11:42:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BEBF240A50
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=manikanta.mylavarapu@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=AMXZI781; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NbkLDpPd
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BEBF240A50
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 11:42:37 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3AFxJJ3603310
 for <u-boot@lists.u-boot-project.org>; Thu, 3 Dec 2026 11:42:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=PvdN1HtD5/u
 4YbKUzodjXwHv8pEPELkowuvniKcpaxA=; b=AMXZI781dUt55fzQydASZNT+XUy
 KJ1WC1ehEg+7KDrCkI1Vn7hwNbD0p9DJW4/T38FcYUfwUXx8xqP+ff4WlJ3yLzLK
 OIxkImLCCtnGKUGE0ZbnTVNIfUdsTer799e8G1GLY1RDUvXS5ZjyRbous0x3m19Y
 od3Dw1bYdhOJm7IGLM3wuAAZn07AOdXvPS7N+UPM0fkzd1+ByslHnDwqLP8e0L1N
 ebUJ3pP8s4guMMe9gSRZenok5xqbU+pTupRr7xmJwPjvKzgUvVlgDg0lfhgbePzm
 qo0C5nEMfwsPwojs1IdssI3XVEWZDavGn4H6YZviL8m7Na41lS8W+/DbGGw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c991xa-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 11:42:37 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b592e9841bso16837357c88.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 03:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796298156; x=1796902956;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PvdN1HtD5/u4YbKUzodjXwHv8pEPELkowuvniKcpaxA=;
 b=NbkLDpPdeS5KfI8rTJ9cd2kReCK7J5qhUFN9XcIWtxo21ZAWnQWeFofdTBiSSTKcJz
 RSfCKOmBG+i7zwXRzjP2zOBGh++/QxfQ95a92H2mfAxudAckZp9zDjy5THAKPF3Nch7H
 sdfoNwvx0ZySkqG8wG4fqrSZFCaN/4QBLmh17eyuU1xK85ygFHCnumwyh9aHMFMFTp8P
 mpI/2C4CVGf4zXIpgy6M7LDe3d/NSjPVrUknNTphoL201QSb7Ww0830o6Mt1fq2J1ZRV
 1W6e1HNZ+VbzKh8y5wfav0mu+xl33p5u+sDen145fgnSk/vbytEjhHJ3+oacjTMPWooS
 1a5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796298156; x=1796902956;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PvdN1HtD5/u4YbKUzodjXwHv8pEPELkowuvniKcpaxA=;
 b=p3bi/WH9t6eXmtv5J5AaRUxrpJC9iquyHzwf5WfHGnd+iYMqwM235IsZ4BAWx1PrS6
 6yifXzIGQmyV04vdWImsBwzCc3oAAawKyAMz56Fh0ZyheVuxHhLDMAS5xNMXm6ftVxGD
 amV/16r1MQY7re/CqzJrUj2x/WsgtY3ijDnoNg1/deeGHgmPVM+28xZiqSaZa+KAkep1
 Q9z2xVU0VHDR1RQWYMEqDl5B8oV+OvjUrv0u2QQSLbH/OqLmfFhLm8TTQoLgU+Of5sdS
 DD1chR2wkkNA3uB177mPC70GsFcWQGjOUmDxJSiOwYJHKKQCKXj5xwPRhbct/qkoK6HE
 sPBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE11ZBwo5IDz0wtf/dl8fKGaktVBhyPHlvbCuyNDO9Id+qrnIbfCbzcJXv7jeByhpOZAUn+LVs=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/NywTZS+2gCttTy6NMqoCLx+sGx3w31O6VX/iV/C2GeBynHxd7
 RhiZ6o1Hy4TFV71tOFDo6L3nYjSuYOa8wdUnvse7iuwfxD2DNQdtSCH5/bpJr2dSor3D+/iF9kA
 oBAnqCHf+7AFbLAV+0kUwGxXpNmojKt9cIaIbj92Ssrz13cNv63UgLnxhdQaZXEu6ZmLmXX4=
X-Gm-Gg: AZFdTZcyX377pxDFBax9v7IhcvltmFYHCnAXoJ8rqcJlsg6uODZJNskrh9JHmKOqbSC
 PIGVnTAwE/YRRbr95y5yt2CNGuzK+QACbwqVaLCi3MMZvC+nuvqEgL1Ui+GaMYC7VMbes8lYG3f
 +Gh5yrY2Mius54zZe96bMPl+pxX4tdMBoNpUx4NiEun351bZca/Bm7GW7qVsCG3UYqOumWd5L6b
 KWs4reJAdAZgTeVTWwlBCBXyUiKtde4rydSCDTXhSCC13sUxGpTqra0PAF+fHTmIN9bHsTYBY19
 OzW0A3c+y5HnPFuAtgU6hn3e3PaRym2rwozZ5pGCTSronF04JYFd+Lh12HCVQNU/lC3YWayFapV
 FiLQymonR33dLWlZi8SmgFyxJVoFO+G+UHB3V5fOXmJHceqXhxa38kbC3PzgnkIAD6Hl2X/PBX5
 Wh
X-Received: by 2002:a05:7022:296:10b0:1b5:c1c7:6a41 with SMTP id
 a92af1059eb24-1b5c1c76a8dmr7399496c88.23.1796298156410; 
 Thu, 03 Dec 2026 03:42:36 -0800 (PST)
X-Received: by 2002:a05:7022:296:10b0:1b5:c1c7:6a41 with SMTP id
 a92af1059eb24-1b5c1c76a8dmr7399477c88.23.1796298155854; 
 Thu, 03 Dec 2026 03:42:35 -0800 (PST)
Received: from hu-mmanikan-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5569bffd2sm94823617c88.0.2026.12.03.03.42.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:42:35 -0800 (PST)
From: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
X-Google-Original-From: Manikanta Mylavarapu <mmanikan@qti.qualcomm.com>
To: varadarajan.narayanan@oss.qualcomm.com, casey.connolly@linaro.org,
 neil.armstrong@linaro.org, sumit.garg@kernel.org, trini@konsulko.com,
 jerome.forissier@arm.com, balaji.selvanathan@oss.qualcomm.com,
 aswin.murugan@oss.qualcomm.com, manikanta.mylavarapu@oss.qualcomm.com,
 pranav.vinaytilak@amd.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Cc: kelam@qti.qualcomm.com, gpotnuru@qti.qualcomm.com
Subject: [PATCH RFC 2/2] configs: qcom: qcs9100: enable Atheros PHY driver by
 default
Date: Thu,  3 Dec 2026 17:12:01 +0530
Message-Id: <20261203114201.1036729-3-mmanikan@qti.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203114201.1036729-1-mmanikan@qti.qualcomm.com>
References: <20261203114201.1036729-1-mmanikan@qti.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b1155ad cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=pHTvRHwns-ftNVw6rT8A:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: ICQ4ElSJh9SkrFFHFmguvadf4pHQZpXF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX8kmu25zQJr2K
 gGcf+YZtfrBovPudYeBxynpcZJol166mLc3BpMyBKIYbdWFMmLfesIB2jaluE9u7uCFeEyWvcp8
 6v2gQ+gkPNTUdIO853fi2xf7C2t0Mz2ntqa+7u7Qj2xfX7NnXoo/han66Z/EMhd5OFtthxlhyGt
 T4nhZStGsN7ZDExfJJ4m8S1Nh4xTVPIjhgB32O/EVmwBXBJ5G9Pdi2yIZywUIJbeUU1N3jARDcF
 jYiGNmvkDF9jcuU3Y841xA5XbEhGJb101JotZ9SVajz1nvXDK10qFhJ1DN/BdcJU/5HB/jHq9FO
 C0d90WkOqHAjmVM3qq+dwb1AN83vmbj87FY5NHKY/t3zgIpwWH9pfCR+tS+YP2OJaDef73q5N6i
 JuvTPEvCmXS3AJwuChhXmcy6J3+D9Gy+boEDOfs7dLKyWvIzyCJS8Lop3u85+xY4VSBfVlgMcoC
 /EMejkA5Z0EpS27APlA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfXxtM++mzDwz5d
 H37ZAHTKzPLYx7A++8CJ5+5AlRvT/EmQVJsq9VYQqRCfgxb8ND2qaircWBosuku1fuPOQ2KFqPU
 e35/vb6AhpKTJWAQL8NdL0xFJQ5ebYc=
X-Proofpoint-GUID: ICQ4ElSJh9SkrFFHFmguvadf4pHQZpXF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030046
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>

Enable the Atheros PHY driver by default to enable the QCA8081 PHY on QCS9100/Lemans EVK.

Signed-off-by: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
---
 configs/qcom_qcs9100_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/qcom_qcs9100_defconfig b/configs/qcom_qcs9100_defconfig
index 342f128726d..6647aa4bf0d 100644
--- a/configs/qcom_qcs9100_defconfig
+++ b/configs/qcom_qcs9100_defconfig
@@ -17,3 +17,4 @@ CONFIG_ENV_SCSI_PART_UUID="71cb9cd0-acf1-b6cb-ad91-be9572fe11a9"
 # CONFIG_ENV_IS_NOWHERE is not set
 
 CONFIG_WATCHDOG_AUTOSTART=y
+CONFIG_PHY_ATHEROS=y
-- 
2.34.1

