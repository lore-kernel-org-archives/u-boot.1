Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEBE606A31D
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 03:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dmNUWAxa;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k0xlnQuE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dwyK8Nve
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D9AAE81240;
	Sat, 12 Dec 2026 03:57:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P5YyobyNmY_A; Sat, 12 Dec 2026 03:57:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 849DE81EB4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797047854;
	b=gVO4mPYXHdO5P8AmT9zQMaI00C8JVLBGYEktV63GlhENjZGMJwTgaNFO5wbzaq9G5E+3
	 ql525sciKcbvTa1XE66Wf4WvBe6AvifGn0fdW6ybwxNngoTfla3k1Swz1G3maIugg4HnC
	 dDGfmAbPKwrt9FndiwfH8I7+mNie27rROxUAx7sdEH+fCA1Gq8TKWX9qjKpgPTNzY6/NT
	 NMbdXPB/h7UWrJCqrMX3w7XU9kxb05vKOLQsSr3BMaLRTAyrX1HdAoh377TmoKH9QochW
	 c4+ndozZC0FYjoHJO1KGqbHqNTnaZZ6ZBCXkADZBq2BfP9mSLUJGLxhH29uVuUxCj0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797047854;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=BwFXg5EFpVdBdZnMvA1iknYm9qluKuNX9DcQq0/dOIM=;
	b=KY9xuvh96N8AgzN7KyXl1OKxWdW54ZaXTl+rqqypQ45t9G3t3FAXSdDzKU9JwVq3qdn/
	 IFABrnbQ3uC469f+ZUqQrRPhhLBr74YsTYolgeNZrXMhtydKr1advcu3VI0JntxX+nWBn
	 nZ+R1uZd6aZ4ey3Hcn9RJ0XS4hQOGqjzSikayD1420t2DTRMGoCgdJzchsy2KAZM4TeJr
	 3BKOLAQzEvAvoZEwiHhb9gJXXKy36rc1JufQZ9aejUwh78okxCERrTt+HM/zgZWjMzG9G
	 foD7eu0OCNf9M2sDk8aUlxBbGsz40GQlCiYIFLlUFlnhsMI6QZQvXlMRiGcuJZWvBVQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797047854;
	bh=BwFXg5EFpVdBdZnMvA1iknYm9qluKuNX9DcQq0/dOIM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dmNUWAxaim3lqsMkjOrXVEqjGpy2m3bNMFQruBJ69Lx6aITKdTj18rLlUM7V2ek/2
	 c23tHF9O3G+ahBYZvyl2JnUukMCiWbl4nPlpubYSU/APKvh0GD1H/JVEcAWR6BPDBj
	 Z7JI9UAR8oRlmH/8T+xWbhrn1rFsigtqUPAIhpqDiKmqcS5I6+QzlqQXAy6Cge0EnX
	 bkqB2pJm55azVocUgT4tFXEcRnJG18bjNlwByNoBB15fqgSjyPBsNVTRz4f7GggDmK
	 5JjhU24Hb6rg2FTMreRuXU00AlWqglke75AhqHFBp36w+rdNyPvoXLblwJpmr/oKRn
	 Fl8WbK3WyIs5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 849DE81EB4;
	Sat, 12 Dec 2026 03:57:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 12D271BF
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 045BD40198
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e1CO41Qqa4QH for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 03:57:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C42FF4007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=urvashi.sharma@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=k0xlnQuE; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=dwyK8Nve
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C42FF4007C
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:30 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC3PZOM1961315
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=BwFXg5EFpVd
 BdZnMvA1iknYm9qluKuNX9DcQq0/dOIM=; b=k0xlnQuEDinhBFTyzJSOsiuUW6T
 MZYTF80xaTcvY76JRZT8v4vILUr04MMhK0lLf7ghAHnBfm8AZoQPH1tonC1WcFHT
 7oD9S7IqkwTiJIelSVoE/xEmP/paleVNFtdRj4l+uVQYIUGfYGk+rEpMrOuepj0x
 l5xISiO43kQyRFDyOxxGrxyzLS1loiKMt8XqtDvwt/oQX/tu2D3PnCojaNgze8nr
 7o3UO893WV66t8KK+DTHyYscsfCQ94zcyEKvEFjrgJQz60jerPO6tFRXFH7C+9i8
 2hy7J1R1RZFW1O2eDubCmemebzZIAqPTTYXrAQ2Rb8aZZ5ceXyu9knRKuZA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgxbug1rs-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:29 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-389f9109379so411559eec.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:57:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797047848; x=1797652648;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BwFXg5EFpVdBdZnMvA1iknYm9qluKuNX9DcQq0/dOIM=;
 b=dwyK8Nveygn7yNeH8x5W1eM2vFnFKyYpf1kkfFeY8D4MsuH0r08ANxQW8AtF5t8vvW
 Mx93rrnH9c2ElUH64WbC7fGVkgLc+jRzzcEVbBhpn+ZwZoMKaYXaqSTqvZ0dwTGGHBaL
 95rH39Sl97Eez1UdVRRiyo2jK1rFVVm/rphAIPGEQ33xOUob8S23MkTA7mneNkxYuIIe
 5c55G8MhkaGjT4vXPFa2rS4XcQR9RHET1+mOOKx79Ugxsg+gwq7ENuP2Hu3wIapx8aLJ
 cPcm3GZkA2K8bqBgIdhcPkhFyvAcU/CKVfiqJUm5y708dLlDnCzmSHHyhrF6Yn8/9tjT
 McdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797047848; x=1797652648;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BwFXg5EFpVdBdZnMvA1iknYm9qluKuNX9DcQq0/dOIM=;
 b=jQ2pwDSyTsz4raIbsWNNz4n9lfx340Xo3uP7shf3Zqc0ivn4XBtrdBN8uT1DSjSVW/
 jTQ4YME5siet+Mpkv1IQBG+vDMFJazZOvs/HAlUQtCNqgP4FDd9MzvOUp1baZbs8/pqj
 yqmJb8neFamhXikvr5o3s/jSq70pXqnK59Jvg1dubKKlTDpKoQCUfO0zpoTbNlLChnRq
 Kj4TbI+yGcVeZTWpHoXByedGhLjoYy9NstpowTbNCvGXD2yzWv09l3NALWTqnr7qfNVa
 vhi+m96656mrcF1Yh6cU2PYm/j4ZpM8P0KuGqGJF82qs8aU7v5BXGP3JkwqSxHqaqBMH
 SDNg==
X-Gm-Message-State: AB4q+uFVXeLZIB0j8DwL61EhcQXH7VwT7zwR/kKc1sgkd6HsWjAMnwuv
 In3h9qjljZ8qTPppA/N0KRrWtz5zacYUzvPZ03N5tM8eOqKUAmY+AE/PlQuJBPqwTREiLuxkqcZ
 41WTbr8iAld5tOyrnDeSDlo5exL5tCqesJ2Nhby91OoeBAAUfv38UHmy7hBoU93jXG8kqWa8jqj
 EJwA4=
X-Gm-Gg: AZFdTZc9VQTdzuyu7qEJkJzS2JraFCL0JUkGTJN0R0MQm+uTO1C0pI2YTWHSAraokbQ
 nLdHOVVy3cp49mPDR0hPX/ZUoU5JxyhaULCabP8LcsDa0c3FkF0QEXmT7kR3ttfjEA7r/NXUtUL
 a/AZEYM1nv5SP03jn5l2GjUvg3e+f8yELYCDKEaQNEx4324oAuFgieBgW2vd9FUZ9c/rFGUyU+/
 lVwEL0NjkeK5SaVGowU+mqe9ZomFV0sGFAi1pVkMEhO6pyYZpFfI//hP9EyM8W/HwNyoVXNU71W
 Gsz/VkvDENP7QjOYbV39v7sDm1PbOCviWd+vMpgqbIGkQ7XCYf4zTdhEiWYNL/FZMY9ac0yOnjZ
 vwjKki41qR8Tjc9/bHTExpDmHwi9ZHm+XJ6gNMEyegcjBhCj1m9y+xvmIc+4eF/CqiuUps5CJ4c
 husYFMSLqaFmsiTx2vi5JPnlyLe4hGAQ==
X-Received: by 2002:a05:7300:8cac:b0:386:cf0c:8482 with SMTP id
 5a478bee46e88-389e361de60mr4379814eec.24.1797047848239; 
 Fri, 11 Dec 2026 19:57:28 -0800 (PST)
X-Received: by 2002:a05:7300:8cac:b0:386:cf0c:8482 with SMTP id
 5a478bee46e88-389e361de60mr4379792eec.24.1797047847642; 
 Fri, 11 Dec 2026 19:57:27 -0800 (PST)
Received: from hu-urvashis-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b622068289sm1992282c88.1.2026.12.11.19.57.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 19:57:27 -0800 (PST)
From: Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Digant Shah <digant.shah@oss.qualcomm.com>,
 Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Subject: [RFC PATCH 1/3] blk: add scatter-gather read support
Date: Fri, 11 Dec 2026 19:57:17 -0800
Message-Id: <20261212035719.878297-2-urvashi.sharma@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212035719.878297-1-urvashi.sharma@oss.qualcomm.com>
References: <20261212035719.878297-1-urvashi.sharma@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Q4tHcI2a c=1 sm=1 tr=0 ts=6b1cc629 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=k1EWUMBCEO-BbWFXQrUA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAxNSBTYWx0ZWRfX7nlzUhOWJrwI
 ETe0AL78IvSxecvk+80JXP1pSxTkscrnlqR/fpASv4eZ+cc9fYw5/q8XimTjaUlkGZ8QYKJRZiB
 RQVwaTtBC8Ab8JwtdmfCk4MdYzlrQwIDkkOh20zV/02FAYENqD+yk0IoDLj0SX92gtwTIVf4roq
 56cIlgHX50mK6wegsCkxXtWJP1MRQWdQWS5IRHz0tpePtOJzC/XE2s3iriVln7qGxghHGNu0DIN
 Rw0/2VER964j9cWaxJff18bnZ44qnicXlvhmWUbCM7JkH1Lu6i5+KOcsxRKon8mGXSxQSMogdee
 Qa9Rf+RL7DS6N4cnAParqVUvLGubCW878ArS8rCI8xINbIFcePsldxP3bhTAmarx1g/+mgvAuJU
 7xmstXH9CW4/blSThhBn6Kj/zZfElmFyxTESLvv0Z59DIpaBHFJPENC8386WHMXO2xyjjqOQ+SG
 KHMhp6YxB3aobo0drkQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAxNSBTYWx0ZWRfXzTUPjy3tGA4G
 Rz1BAIRxbqVz3LkYFC97kDRMEToL4bvi+umtGDshOWWQKnamwfti3g3JxsuzY6PJ14KZw6q09IZ
 kLIwFqYH4Dx1xyHgMNEHLtXx9VA0YP8=
X-Proofpoint-GUID: FC7rIjLD9wOGOASTlmHHUd5pg-NIRw9R
X-Proofpoint-ORIG-GUID: FC7rIjLD9wOGOASTlmHHUd5pg-NIRw9R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 spamscore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015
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

Reading a contiguous range of blocks into several separate buffers
currently requires one read request per buffer, since the block uclass
has no way to pass a list of destination addresses to a driver.

Add an optional read_sg() block operation which takes a list of
destination buffers, described by struct blk_sg_list, and a
blk_read_sg() wrapper to drive it. The wrapper checks that every entry
is a non-zero multiple of the block size and that the lengths add up
to the requested block count, so drivers can rely on the list being
sane.

Drivers which do not implement read_sg(), or which reject a list with
-ENOSYS or -EOPNOTSUPP, fall back to one blk_read() per buffer.

The feature is guarded by CONFIG_BLK_SCATTER_GATHER_READ.

Signed-off-by: Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>
---
 drivers/block/Kconfig      | 10 +++++
 drivers/block/blk-uclass.c | 75 ++++++++++++++++++++++++++++++++++++++
 include/blk.h              | 61 +++++++++++++++++++++++++++++++
 3 files changed, 146 insertions(+)

diff --git a/drivers/block/Kconfig b/drivers/block/Kconfig
index adf338ab00c..93844f5017a 100644
--- a/drivers/block/Kconfig
+++ b/drivers/block/Kconfig
@@ -82,6 +82,16 @@ config BLKMAP
             boundary. A common example is a filesystem image embedded in an FIT
             image.
 
+config BLK_SCATTER_GATHER_READ
+	bool "Support scatter-gather reads on block devices"
+	depends on BLK
+	help
+	  Add blk_read_sg(), which reads a contiguous range of blocks into a
+	  list of separate buffers. Each buffer length must be a multiple of
+	  the block size. Drivers which implement the read_sg() operation can
+	  read the whole list with a single request, otherwise each buffer is
+	  read separately.
+
 config SPL_BLOCK_CACHE
 	bool "Use block device cache in SPL"
 	depends on SPL_BLK
diff --git a/drivers/block/blk-uclass.c b/drivers/block/blk-uclass.c
index 73c24fd9176..024727431aa 100644
--- a/drivers/block/blk-uclass.c
+++ b/drivers/block/blk-uclass.c
@@ -467,6 +467,73 @@ long blk_read(struct udevice *dev, lbaint_t start, lbaint_t blkcnt, void *buf)
 	return blks_read;
 }
 
+#if IS_ENABLED(CONFIG_BLK_SCATTER_GATHER_READ)
+static long blk_read_sg_fallback(struct udevice *dev, lbaint_t start,
+				 struct blk_sg_list *sgl)
+{
+	struct blk_desc *desc = dev_get_uclass_plat(dev);
+	lbaint_t blkcnt;
+	unsigned int i;
+	long ret;
+
+	for (i = 0; i < sgl->count; i++) {
+		blkcnt = sgl->entries[i].len / desc->blksz;
+		ret = blk_read(dev, start, blkcnt, sgl->entries[i].addr);
+		if (ret != blkcnt)
+			return ret < 0 ? ret : -EIO;
+		start += blkcnt;
+	}
+
+	return 0;
+}
+
+long blk_read_sg(struct udevice *dev, lbaint_t start, lbaint_t blkcnt,
+		 struct blk_sg_list *sgl)
+{
+	struct blk_desc *desc = dev_get_uclass_plat(dev);
+	const struct blk_ops *ops = blk_get_ops(dev);
+	struct blk_sg_entry *ent;
+	lbaint_t cnt = 0;
+	unsigned int i;
+	long ret;
+
+	if (!blkcnt)
+		return 0;
+	if (!sgl || !sgl->count)
+		return -EINVAL;
+
+	for (i = 0; i < sgl->count; i++) {
+		ent = &sgl->entries[i];
+		if (!ent->len || ent->len % desc->blksz)
+			return -EINVAL;
+		cnt += ent->len / desc->blksz;
+	}
+	if (cnt != blkcnt)
+		return -EINVAL;
+
+	if (ops->read_sg) {
+		ulong blks_read = ops->read_sg(dev, start, blkcnt, sgl);
+
+		if (blks_read == blkcnt)
+			return blkcnt;
+
+		if (!IS_ERR_VALUE(blks_read))
+			return -EIO;
+
+		ret = blks_read;
+		if (ret != -ENOSYS && ret != -EOPNOTSUPP)
+			return ret;
+	}
+
+	/* Fall back to one read per buffer */
+	ret = blk_read_sg_fallback(dev, start, sgl);
+	if (ret)
+		return ret;
+
+	return blkcnt;
+}
+#endif	/* CONFIG_BLK_SCATTER_GATHER_READ */
+
 long blk_write(struct udevice *dev, lbaint_t start, lbaint_t blkcnt,
 	       const void *buf)
 {
@@ -520,6 +587,14 @@ ulong blk_dread(struct blk_desc *desc, lbaint_t start, lbaint_t blkcnt,
 	return blk_read(desc->bdev, start, blkcnt, buffer);
 }
 
+#if IS_ENABLED(CONFIG_BLK_SCATTER_GATHER_READ)
+ulong blk_dread_sg(struct blk_desc *desc, lbaint_t start, lbaint_t blkcnt,
+		   struct blk_sg_list *sgl)
+{
+	return blk_read_sg(desc->bdev, start, blkcnt, sgl);
+}
+#endif	/* CONFIG_BLK_SCATTER_GATHER_READ */
+
 ulong blk_dwrite(struct blk_desc *desc, lbaint_t start, lbaint_t blkcnt,
 		 const void *buffer)
 {
diff --git a/include/blk.h b/include/blk.h
index 8d1b70cabd3..d5176077300 100644
--- a/include/blk.h
+++ b/include/blk.h
@@ -199,6 +199,28 @@ static inline void blkcache_free(void) {}
 
 struct udevice;
 
+/**
+ * struct blk_sg_entry - destination buffer for a scatter-gather read
+ *
+ * @addr: Destination buffer address
+ * @len: Buffer length in bytes, a multiple of the block size
+ */
+struct blk_sg_entry {
+	void *addr;
+	size_t len;
+};
+
+/**
+ * struct blk_sg_list - list of scatter-gather buffers, filled in order
+ *
+ * @entries: Array of buffers
+ * @count: Number of entries in @entries
+ */
+struct blk_sg_list {
+	struct blk_sg_entry *entries;
+	unsigned int count;
+};
+
 /* Operations on block devices */
 struct blk_ops {
 	/**
@@ -214,6 +236,25 @@ struct blk_ops {
 	unsigned long (*read)(struct udevice *dev, lbaint_t start,
 			      lbaint_t blkcnt, void *buffer);
 
+#if IS_ENABLED(CONFIG_BLK_SCATTER_GATHER_READ)
+	/**
+	 * read_sg() - read from a block device into scatter-gather buffers
+	 *
+	 * This optional callback reads into the whole list with a single
+	 * request. If it is not provided, or returns -ENOSYS or -EOPNOTSUPP,
+	 * each buffer is read separately with read().
+	 *
+	 * @dev:	Device to read from
+	 * @start:	Start block number to read (0=first)
+	 * @blkcnt:	Number of blocks to read
+	 * @sgl:	List of buffers to read into
+	 * @return number of blocks read, or -ve error number (see the
+	 * IS_ERR_VALUE() macro
+	 */
+	unsigned long (*read_sg)(struct udevice *dev, lbaint_t start,
+				 lbaint_t blkcnt, struct blk_sg_list *sgl);
+#endif	/* CONFIG_BLK_SCATTER_GATHER_READ */
+
 	/**
 	 * write() - write to a block device
 	 *
@@ -287,6 +328,8 @@ struct blk_ops {
  */
 unsigned long blk_dread(struct blk_desc *block_dev, lbaint_t start,
 			lbaint_t blkcnt, void *buffer);
+unsigned long blk_dread_sg(struct blk_desc *block_dev, lbaint_t start,
+			   lbaint_t blkcnt, struct blk_sg_list *sgl);
 unsigned long blk_dwrite(struct blk_desc *block_dev, lbaint_t start,
 			 lbaint_t blkcnt, const void *buffer);
 unsigned long blk_derase(struct blk_desc *block_dev, lbaint_t start,
@@ -307,6 +350,24 @@ unsigned long blk_derase(struct blk_desc *block_dev, lbaint_t start,
 long blk_read(struct udevice *dev, lbaint_t start, lbaint_t blkcnt,
 	      void *buffer);
 
+/**
+ * blk_read_sg() - Read from a block device into scatter-gather buffers
+ *
+ * Each buffer length must be a multiple of the block size and the lengths
+ * must add up to @blkcnt. If the driver cannot read into the buffers
+ * directly, each buffer is read separately using blk_read().
+ *
+ * @dev: Device to read from
+ * @start: Start block for the read
+ * @blkcnt: Number of blocks to read
+ * @sgl: List of buffers to read into
+ * @return @blkcnt on success, or -ve on error (-EINVAL if the list is
+ * invalid, -EIO if the device read only part of the data). This never
+ * returns 0 unless @blkcnt is 0
+ */
+long blk_read_sg(struct udevice *dev, lbaint_t start, lbaint_t blkcnt,
+		 struct blk_sg_list *sgl);
+
 /**
  * blk_write() - Write to a block device
  *
-- 
2.34.1

