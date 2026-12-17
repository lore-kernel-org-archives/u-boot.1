Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3979D606A33D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=puOPu9j1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQvEN/r0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0F4DF60F0C;
	Thu, 17 Dec 2026 08:42:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1xXgvCXZXd1j; Thu, 17 Dec 2026 08:42:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 600D160ED2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797496928;
	b=r9+qAA2GPnZcUpd6G76eXgjqkBk06S100LW8FqVjirRdwPli49pQ0NE0cZGRzgQPUBAT
	 GtAhtGD8/tc3Bw5T60IZ/XpfllVay+ThCB7kNSxpEpyU1C6EuLD9rKshpriaSV67rrqdo
	 FMr+YZP9u7JvUH5VP/5DJKJq653ow+EOypRKdva/w/7bnwu764lbu8Fqxq5AIzzy4IXsx
	 RjtRQ5mDAtpZhq/eACVCEi4a3LzqRm8V+KmDZPWh8dZZ2hyIzU33ChyM6QXNSBvvZkyoh
	 ZgOxVOdSPQaqGnIFFDDvGpB4IRlail3q+p5IhgXYDGX+oby8JEDvkBVzUm9JZC/4M3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797496928;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=uf0b7fcxaTuLjMjOlCh43zJyelsx4gtN9FoUATUS9s0=;
	b=TxoY5Heb5oB4I85NSOtOGOElS7QKPg3LwsOx1Y8vfc7GguIcoLQuc+OzmZipJJdmY12z
	 364ETxsEbdHkCvkVgotz/U5WYSnfAl33E8lSXy9xmOru1YSI0QaWr2Pk9lMuOXsplaN8w
	 GDffsOAAwQ9z2LKHvEC+0Q609thGU/vcOCp9iK0/24+4fl2BdE/ns6wF/3C5k0nGzVZew
	 UCgMqOkV+74wT0bBt2zRrF88+Ez5V42+Na34ryzkFU+DuCM2sSAUW6y9CShOy4HVX6Q19
	 TXHxY7uil5IQpgzM1Gz55zEJNRlZfu1RAOFwSa6D2sEuKBjR6e6YZaiorBhAXQMxODw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BQvEN/r0";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797496928;
	bh=uf0b7fcxaTuLjMjOlCh43zJyelsx4gtN9FoUATUS9s0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=puOPu9j1gOEKM092nMKnBf30XKfsJ2YiBztQNQnQzDB9UDeXOhw/bm4nd9HWYUcfc
	 6IivS9qyF29SmckriZu2QEFxadIyV4SP3EyT33Vgfb00Mnd9X+gZPEDoW/oZek+TLF
	 9IUK7+so5lHHeLelOMvQu4l1kCpGlyk1Vmn5e2OZsODzMvJJzXD+mK8JbBTHAYUrHN
	 nvb3Ljkh57a7uSoTYwt7cM3ejA33UxwaMVqjYwSgZXdTCmXkwRtFIu3M7xSRQ4qTIu
	 LcEv0hDwkhVTzezb9msD5V8DTpQ5IlmHuxTexT9xClPJ5utru17IHmFwIOQGKM5YeH
	 bFvEtKb27tF5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 600D160ED2;
	Thu, 17 Dec 2026 08:42:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0907B1A6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:42:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E200560F08
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:42:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y6SZ0j0KDV3l for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:42:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 28B0B60EFC
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=BQvEN/r0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 28B0B60EFC
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:42:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E559440427;
 Thu, 17 Dec 2026 08:42:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4445F1F01564;
 Thu, 17 Dec 2026 08:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797496924;
 bh=uf0b7fcxaTuLjMjOlCh43zJyelsx4gtN9FoUATUS9s0=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=BQvEN/r0lqJL9Mht3X6vXW1fvoQTu6+iIbUNBS1UG3NMIbqH6O3LohmE/Hmd7O7U8
 s4QRAi1y/aVvDqJNohXaPhPU6zip5xN+JI5wISHIxcIqKE4sj3jGnT44z8XF1tgdZZ
 9oC9CgfUZwYU1uIr3SHp19twFAtbeOCnDLH504FgaggvHYeoS04Q1eaeF3gOKdOV6a
 uOnrJK6Vsi9g6LJm/0XgM6wRxrpq20oTpBcIOSlYx5XnipTtFIlWOuTyryi+ABRAwb
 wNb+vGAdQKT6dPpJJCONtuO8Xc/SPfqsfgKmBvkqMm6Vl0IAuIKaqtyrCGHuQLKLbp
 gZUHdZrfUNVPQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 7/7] configs: ipq5424: Enable GENI I2C support
From: Sumit Garg <sumit.garg@kernel.org>
To: Gurumoorthy Santhakumar <gurumoorthy.santhakumar@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, u-boot-qcom@groups.io, 
 trini@konsulko.com, ilias.apalodimas@linaro.org, peng.fan@nxp.com, 
 jh80.chung@samsung.com, sjg@chromium.org, Michael.Srba@seznam.cz, 
 Varadarajan.Narayanan@oss.qualcomm.com, balaji.selvanathan@oss.qualcomm.com, 
 aswin.murugan@oss.qualcomm.com
In-Reply-To: <20261021125003.2948090-8-gurumoorthy.santhakumar@oss.qualcomm.com>
References: <20261021125003.2948090-1-gurumoorthy.santhakumar@oss.qualcomm.com>
 <20261021125003.2948090-8-gurumoorthy.santhakumar@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:11:44 +0530
Message-Id: <179749690412.26825.4356864884094232472.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=419;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=foDT31KIr7no5uzV/I37kleW5lruJoIbbl7RHPsyDMM=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVF/iIVep87LzPsjk0bP2FP7Knyrp/LThydpnsq+9SW
 98dSV2Z0VHKwiDGxSArpsiS+vXbtG1C/2pDrU7wwMxhZQIZwsDFKQATOSTJyNA0VVn+0e4fnJ/9
 ZN7k6Ep+efKs0LR2e8C3kufHHwm+a61gZHhxVjr+0dRjW12ORe1PUhY11520jv1omHZe/qJrpzZ
 26HEDAA==
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Enable I2C, driver-model I2C, the U-Boot I2C command, and the GENI
> I2C driver for IPQ5424.
> 
> Enable GENI minicore support so the GENI serial engines can load their
> minicore configurations at runtime.
> 
> Signed-off-by: Gurumoorthy Santhakumar <gurumoorthy.santhakumar@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
