Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEFA1606A31D
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hltznNBO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tqiw4IVp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 170EC40B38;
	Fri, 11 Dec 2026 13:12:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Vvlt3SaO-ux; Fri, 11 Dec 2026 13:12:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 61D9740B2E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796994768;
	b=fSxebKbt6+IOcakk08Q4ZCGKz63loRkUUQAbpEf6a5kuWWFBCCeev4HfSMbc+0hbSndh
	 +S37d0TTr46ehXPD4v13Fq3G7c0yfPnXDTnvx0r6xV4bwVH4GFdGn7t/QxTow3TPwqty9
	 50aE8O8Uz70E4RAx22yr4+dzgJvnR5Z+QeZhSXui0s7vvAieuNtpteMzebZY7jM0L97Rk
	 7X1btCcLtGqhuTjykYPALNhYMnDpckkULD8nN/gU55y5AHvwKfmCpVFuQk5p+ZR81e1cQ
	 XJDzBNabdZb7lRMg90cigT/KtSwU5JljGSvB6cixrshczLgQEzLSvt26ICFkl3EFsAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796994768;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=QKiCHp1BlZVTZIgKxNAfFm2K2kOCDc1RY/TQd7sG3D0=;
	b=ObOTJYAoXwB5vaEnmCcT/siHYRijsMgFuZxCuo1tpwUUomCTFGyNsOB+bf6PsKKJn3Ur
	 n5W2qhKwSqr1wK5qUuIePRXAY5Z8ngvLiyyMzeloSNck9YmFIVzC8qz5iNO+rvThRDC8P
	 EkttWCXhLbzk0xuFtShkwLjTC4mwRgw3i7bZGSI20ojZgNxNCAZ6gE+W7cfkFoWp2FtpP
	 4n0Z7ObjVfGKN6hFXl0LYrREySSlYn7icRNgZklIf2qsBdu6W5wdNJA7SIzmGABiVT4Q5
	 9aqe5SM74oqzWE+qj+4n16vwDQ80x/6K7v6le4SJnlhrGKmNTWTj6pAOdp/uFCY6AoQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796994768;
	bh=QKiCHp1BlZVTZIgKxNAfFm2K2kOCDc1RY/TQd7sG3D0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hltznNBOe6sKYaS2upSbmkWlJeHYwR8RjtNa0MIWqpNthpwI1NWSK5rg8OfWcyujS
	 K8rMdtT530c0v0uoRto14St14jTV/RA6+64PJi0agAqX7hGWhPsAIoKcncoNVt5sFg
	 BtcvDj0hsJg2Mzs8PCkwndoYcAFU9DJiQH/wobNk+10iFwbDfGy575quMi54t4Q81Y
	 focirbEXYxHketMpXoI2ntOb0pKYepHUPh5AMjx7JmVHvqFv2joQ9UQ+yBeDGf6fCP
	 Tv0esZ60yWH5iVtUcBGqyRC1e3+HzAQjns62eYBPf8MoasMSsJCvFCue5bBAdUOo7E
	 yEJo8ljh3q66A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 61D9740B2E;
	Fri, 11 Dec 2026 13:12:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BFCC536A
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:12:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8068760AC4
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:12:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bu6z0D4eSAO2 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:12:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C0B9260AB3
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Tqiw4IVp
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C0B9260AB3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:12:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2310A45348;
 Fri, 11 Dec 2026 13:12:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87F0D1F00A14;
 Fri, 11 Dec 2026 13:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796994764;
 bh=QKiCHp1BlZVTZIgKxNAfFm2K2kOCDc1RY/TQd7sG3D0=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=Tqiw4IVpYdXS5c1xWIPU1WYRFJ/aJEacXOZmqIHvoAO+T7RLPcDFi+8ZAoPZhW81Y
 wQSEp2Lsw/RU9+Ncs/sdggD+OsRuQ4f/ag0k3eaGoM1OFtDF6wT9KqEclfq7kA/k6N
 O9vcXXpIJ15shRYNHUay4h8jgvKCsc/OCoqZce3GWWx1xMwyBOG0PK0gTYOthZraLo
 3Tmbmne/hjzEZQNvr2gxI3DyAv+r+7HvupJ+yGNbsT7McrZon+Im6D0LZLpkVdk6JJ
 0YvSZq/JOMFKUw2Hg9+1+D/NGamDGSUbr/vf+US5s/PK0R6rZanulYr7I/pcAjd+rm
 NHCPKcW8D1ofw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/3] usb: ci_udc: take a dequeued request away from the
 controller
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Boerge Struempfel <bstruempfel@data-modul.com>
Cc: Peng Fan <peng.fan@nxp.com>, u-boot@lists.u-boot-project.org, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Ye Li <ye.li@nxp.com>, Boerge Struempfel <boerge.struempfel@gmail.com>, 
 Xu Yang <xu.yang_2@nxp.com>, Jason He <jason.he_1@nxp.com>
In-Reply-To: <20261203-bst-main-ci-udc-dequeue-flush-v1-3-7b3279b0a4f8@data-modul.com>
References: <20261203-bst-main-ci-udc-dequeue-flush-v1-0-7b3279b0a4f8@data-modul.com>
 <20261203-bst-main-ci-udc-dequeue-flush-v1-3-7b3279b0a4f8@data-modul.com>
Date: Fri, 11 Dec 2026 14:12:32 +0100
Message-Id: <179699475229.502074.711638820670882483.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1792;
 i=mkorpershoek@kernel.org; h=from:subject:message-id;
 bh=EWxIN+N2QTjvbRmDZ6igFfsPOamxSm0RRXjGFY618oc=;
 b=owEBbQGS/pANAwAKARkNHbRmThk1AcsmYgBrG/bFekSIH735aMKR5LFrjUgm7g7F+7MugBbmq
 yXmHSC9sqGJATMEAAEKAB0WIQQu6UKnth9qvlMTrQAZDR20Zk4ZNQUCaxv2xQAKCRAZDR20Zk4Z
 NQNOB/oCcFpImlccVP6T0FMuFdPdIhOpGWH3rwIAwSZaWyG4s8q1vx1YvDTXdY7i61MfCnkS7zS
 2YuKcMJPrkt4jK0U/gcKHgPvJL0WkWyEZXw3girsDBkSLNtcifJSG8t3Ya60Z+6vzE7tgAvAxpY
 n1//jw9whzL+rLX2yugKB/wooDDzlDWO+y3Bz0fZ2uHpil0vRKImSEP/l6OVcODpFsgnWFc9/j1
 SXh2ReLEi/VNEO7+OZRzk6qymG4x+XF6LaccdwoTvpyu52/ktaIX/rZynz0VDj98XrjCoN7PQkR
 1Dpjh313UGd0jrM38m0irOj3xjHIr8sarfafmtLghVKDK+KX
X-Developer-Key: i=mkorpershoek@kernel.org; a=openpgp;
 fpr=8234A35B45C0D26B31C1A2DA570338B018144F28
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Boerge,

Thank you for the patch.

> ci_ep_dequeue() only removes the request from the software queue. If
> it is the request the controller works on, its transfer stays primed,
> and depending on whether and when the completion arrives:
> - a completion can arrive after the request left the queue, and is
>   then reported for the next request of the queue, whose buffer never
>   received the data,
> - the remaining requests of the endpoint are never submitted, because
>   req_primed stays set,
> - the extra dtds of a request larger than 16 KiB are never freed.
> 
> Flush the endpoint when the dequeued request is the primed one, clear
> its completion bit, free its extra dtds like handle_ep_complete() does,
> and submit the next request of the queue. A flush that times out is
> reported and the dequeue goes on, as the request has to leave the
> queue either way.
> 
> Fixes: 70eaeb03c1fc ("usb: gadget: ci_udc: implement usb_ep_ops dequeue callback")
> Signed-off-by: Boerge Struempfel <bstruempfel@data-modul.com>
> ---
>  drivers/usb/gadget/ci_udc.c | 31 +++++++++++++++++++++++++++++++
>  1 file changed, 31 insertions(+)
>
> diff --git a/drivers/usb/gadget/ci_udc.c b/drivers/usb/gadget/ci_udc.c
> index fc3e789b7584..beac7dc7371e 100644
> --- a/drivers/usb/gadget/ci_udc.c
> +++ b/drivers/usb/gadget/ci_udc.c
> @@ -10,6 +10,7 @@
>  #include <command.h>
>  #include <config.h>
>  #include <cpu_func.h>
> +#include <log.h>

Why log_() here? The rest of the file uses printf's. Can we either
convert the file to use log_() everywhere (in a seperate commit) or use
printf for error handling?
This way, the code for the driver is consistent.

The rest looks good,
Thanks
Mattijs

-- 
Mattijs Korpershoek <mkorpershoek@kernel.org>
