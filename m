Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E15606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 09:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TmWo3Ydh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RocJ4n1p
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5257280DC3;
	Mon, 14 Dec 2026 09:54:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6HoO6df5epVx; Mon, 14 Dec 2026 09:54:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6D81F80DB5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797242073;
	b=b7tdLxqoos1Bc1+lGBIN+Ib3J/OEg0PWfyb0lyh/6DOlsgkZsM3tWSoZNxDjvf/26XW6
	 RyoN34DKivqtHT+zwgaY0WruEr5CRt7RUJ6hjDn6BUGnAL7ZpyB6rJ+4KpMhz2Qap9wLn
	 ZuT+LUI9nbS+ISjMSeVrGvnGduuBh8zRmKEsLgGI38wnZWdHAqgnktQMKKhNG85IUopMJ
	 u3WaaFMbf8Ms6DdYNuY9ZDBBO/9GArU9aAIrNoY+Krh08XjAcFDBlSz+gYL9gaf6zUnBn
	 el3xRyTfCQTGNKj5ltdgdVvC+xaafQrSpW5OAKRIQV7yo1KjogH6/rQydI2WEmsdMFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797242073;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SKOwevD2ccPuk4KUaOBbz+HPEt77uJ7pk1HNnF0MYvc=;
	b=QGOV62BP3gntr+7072TYouz3nQDPIX0VrWg64f4dXFrltFhLApOMZOXqtq6dNBQJHv04
	 ghS/eYXsuDEFBY4I7l+ZLaEYTVGxIaUKC/iLl+rM/J9A0jKMIbPIZ6o7vuzEx6xAj2Y5n
	 HaiI/Qz+5IB8ujnZR/snIKvvNcc0vD9FLcjenDEgwbvQaSj92hnndq2lg4+hwxBF5mTCC
	 36fFkRM2GIxHvNQsl7q89jspoNileCuTj2FQ27tug3HDRvoEoBa6Y3S3PM9ZRyOnGDilf
	 IMfYBj1Frpx3NlpOftR3sTRki1Q4vxonsbwRzAplR/JOysyG0mFBjWy0quvHVifeUOg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RocJ4n1p;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797242073;
	bh=SKOwevD2ccPuk4KUaOBbz+HPEt77uJ7pk1HNnF0MYvc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TmWo3Ydh32IADrZeY4/jVEy7HeRactEdtjZD+17/6c1mjjdzkEx7qZsM/Oo6D1sit
	 KStR9sTA6zlIgScl6k0rOtlYw9/fGNKZAVSonMzOc0Y1iaHuyDn6l7P4yY1ml7prvc
	 zx8d9deIjK4cAEAeXsXFYiKcDej7LDvODr5gqbjrNTaTYnBTyXc5dNfRVGJnFXA8G0
	 zcxDCpotIyVYjHg2VWxraJVxWOdBxHFxbkEVpf6+1bnNMcs2ltFtB+T6s1laSNrFXa
	 H/k7twKLrRNpZfiRYawKwUOJGwzF+Tci+ouQtB5Y0cCDfAaVbmfRy3RnSbfk8zN04n
	 97ULDXgYJkuXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6D81F80DB5;
	Mon, 14 Dec 2026 09:54:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 151762DF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:54:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 12BFF80DAE
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:54:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F4tqbvS3Qrxt for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 09:54:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8039480DB5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=RocJ4n1p
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8039480DB5
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:54:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9D10144899;
 Mon, 14 Dec 2026 09:54:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B80A1F01565;
 Mon, 14 Dec 2026 09:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797242070;
 bh=SKOwevD2ccPuk4KUaOBbz+HPEt77uJ7pk1HNnF0MYvc=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=RocJ4n1pTttEFs8SAMt2PGXd5PNZU/kMwYxABqQ+Nk2P6t6gGP3nwH05JIka58oG4
 NseJHhk0RiFL2OiERbyJ+olCnDtvhaDUgUO3UqSUiQBcCn9Tl9ln16FYLJ63hcbby+
 lnSwGOc7M6xVcB+EFrwG/2Z1ssQxgyUnq2+onH1EtgaCPMniyJo58K3XMVyF69YhcG
 ml1E0yYWk51l5YMx9YIPphYOZMjhwYYqNXgwCQ+BCfMSxiaH1e2zWKDFuWU73sAGAW
 lt93xKvOqlkh5YBj2q9VSzfdMeYIVdaRvKhHoed8eVN32FDyxsP1p/95KhMtMIywkh
 oFVqcEqpccvBQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 3/3] usb: ci_udc: take a dequeued request away from
 the controller
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Boerge Struempfel <bstruempfel@data-modul.com>
Cc: Peng Fan <peng.fan@nxp.com>, u-boot@lists.u-boot-project.org, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Ye Li <ye.li@nxp.com>, Boerge Struempfel <boerge.struempfel@gmail.com>, 
 Xu Yang <xu.yang_2@nxp.com>, Jason He <jason.he_1@nxp.com>
In-Reply-To: <20261211-bst-main-ci-udc-dequeue-flush-v2-3-c75ce51f8abc@data-modul.com>
References: <20261211-bst-main-ci-udc-dequeue-flush-v2-0-c75ce51f8abc@data-modul.com>
 <20261211-bst-main-ci-udc-dequeue-flush-v2-3-c75ce51f8abc@data-modul.com>
Date: Mon, 14 Dec 2026 10:54:26 +0100
Message-Id: <179724206627.502074.9890476964309960463.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=762;
 i=mkorpershoek@kernel.org; h=from:subject:message-id;
 bh=yr7xp6Dwb57qTgmOQKwwTNAhRUu0NjvmOMlkKGn7xZU=;
 b=owEBbQGS/pANAwAKARkNHbRmThk1AcsmYgBrH7zUfKDZ0U8q/0zzQp6AZUDXmqPwIeAI4jhjX
 rdlupE1nQGJATMEAAEKAB0WIQQu6UKnth9qvlMTrQAZDR20Zk4ZNQUCax+81AAKCRAZDR20Zk4Z
 NS8FCACdKPs7OxUH7cC4zRYMOcUOr4Tsi8vclIZRaYfdR5WTyomD4j4c6l/SyDJExDZoN/9nesP
 ujJ79wE+pw8cU6VbWlbhIITix+KqNNF9OYLfLLeQ8uFeEA4JKFo3hZ3m4VsIEYb8x/LIBb1kaNG
 VFeQGq0pdHcEvISpGbRgkxD+SXtAaDbKWY8bEFlbYK8zLs8CRAiZquOEeQG3kAp7AIowb0hJ2Gm
 8m2FtAqYPiu3ED1ZbtvN25tdxq0Dk+a+VE/3LeGXzcR1ekqmYxI5fdeNoeU/jQy72s0tzkydFu+
 fsp/Eu2vYVfiqurt1khxhEjhyB50jCu/39msPiszKfBHlnDx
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 23:45:51 +0100, Boerge Struempfel <bstruempfel@data-modul.com> wrote:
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
> [...]

Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>

-- 
Mattijs Korpershoek <mkorpershoek@kernel.org>
