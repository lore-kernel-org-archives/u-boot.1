Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F7A360A2613
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pJTCKkvh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2gZlzxV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7DF3E82236;
	Wed, 16 Dec 2026 14:05:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dJNJkK7sSKPz; Wed, 16 Dec 2026 14:05:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CA59782101
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797429936;
	b=m2TbiCtsavMyQXBvZf3s7o8z3KaSQD0NR1tngg2ae2seQIzfuhQoCT1fWJtyrAmf9PWd
	 JmBxbgVUlTz3FSmovHEtL2d/JGt5wfsUoT6TbGhGYeloqibhAJcKo8UWCxgH4fDqm1E8c
	 XRucs7hVFZvIkXDxQqyWCA0jrRL4Ia4GumJngoG77UWEx54Sp5uW59QK5JuJjASH+lBla
	 AIC7rt7Ls5yZB+rwwiLJOf+cfK7WYps86hpOWvsTORtFXFmbVWVdsw5nXfAGlwPZiGCK+
	 3L+/7T3pudY7hbbAc4n4v6krV41NBtji6sheyEjEOnwz7POhiYD0ljoWmsupE7giR8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797429936;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ghMvcOlhTIOjAExNk0Xq0JXed1VBLF1agTT3CEHru7c=;
	b=Wn3GJeW6JSTz3eHPlVMa5DoEYKudSc+PPgIkzfsBLE1EL9qVbahAqBxFOZoiiwVbzDmM
	 16vGqKzOhKg1cd/jCE56eziPdOmneQyNy8bzR4ejhPwtAhW7qPC0XTH4pzNyaM0s6MU40
	 cYh5jUZ42WPui6/jWOs+Bo7SB0kKlu9zYaFivYNUIf8meCefD2+3z/ZxTkHRKo+pu4DfS
	 z4hcFvXmAxbxwD9VmjSX9p17VZV4G6X1wwQl96lGylDw92ppq79Qj55qxrdFvj76GTFZw
	 VVE8vam+YxAX1mct2GjWse7bWYZCH198q9trhw4ZUT43mi34EpRyJIqR9T4xXmaOe8g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797429935;
	bh=ghMvcOlhTIOjAExNk0Xq0JXed1VBLF1agTT3CEHru7c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pJTCKkvh550xxOBzSE3b9IHljh/6b5xV0iOYYQd/m0smnxcjoQMgouRjdQ3l7vaTS
	 R9s0XuE+lf01v4tGZ77wtOP4StTkO6sidMAglw2OAkIQ0KfERqYrIIfH7RiLyys0+F
	 uk1IznTApKJUN144tyVx1yIIz7ltvd7Z0Jm/HyiyTEp5slKM6O0Dl6mNzGbRB91RUS
	 SE4pL1SIb9uXNmvBtXTKRMavTs+D3xeSJIp5UIQR1kol8oX0vCV44iLB2MEJ18ytrz
	 naj/Qn77IXC2H3rmr+asFBK2zMsFFS/5ausKeEieT6hLxmdWn+Xns8IMoZkRzsp98p
	 uAb/sONofiIxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CA59782101;
	Wed, 16 Dec 2026 14:05:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 27541111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 19D7740F76
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ssnhuP2ypWiN for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:05:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7E26840F8E
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=o2gZlzxV
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7E26840F8E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 99EDD627E6;
 Wed, 16 Dec 2026 14:05:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5ECB1F01562;
 Wed, 16 Dec 2026 14:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429931;
 bh=ghMvcOlhTIOjAExNk0Xq0JXed1VBLF1agTT3CEHru7c=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=o2gZlzxVKRrG/c9IbVS6g5Krz0vOfwY9b4JV32lbX/JPHLmnrXVt+PY7Cq+p0gx5K
 57Q+PIJXC8RlavcU++EI+8d/iwoHZwKFJEm2PgZGY3v29LVg5VRUdFT42ZaJ756xx5
 /byw//IKSvjxXkxjIocDk2cGcc5xMTgoMv6d0BtEZt17giU44lOui72tZMzynQ7Rt6
 cGHFnd9OBW67C+svUdCHv5itawW8Z6F0o8aPH8k1sUmXBaLKx7xayQNiuBUcELtGou
 mtogysG/zvr9v+4aLrUd3asMsHtzP35U0gek0UGFGzUelreidoc1IjbuZfdLTEFtHn
 bX3hlYtuHx2vw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 8/9] configs: qcom: add debug UART config fragment
 for shikra-evk
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, 
 sumit.garg@kernel.org, trini@konsulko.com, lukma@nabladev.com, 
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com, 
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de, nikroks@mainlining.org, 
 jbx6244@gmail.com, u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
In-Reply-To: <20261207120226.3658324-9-aswin.murugan@oss.qualcomm.com>
References: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
 <20261207120226.3658324-9-aswin.murugan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:34:35 +0530
Message-Id: <179742987546.2855751.9500546279432298147.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=231;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=zI46XpAxmr6Rto6mYWrI1IcqS3kg/wX8ucbfvTZfSFM=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVZjWaLdys59cxj1FwR7dHKMOmL+UhklNDlqh/3ix6I
 szgUvD1jlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZjI/1xGhq3RJwUU3ynuejHv
 fZnrDB4BjWe85aefSinM6TUM8C7fkMXw33s2d+LK4i+uPJ/PqVZHGAU15TbKTg/9fGterXJRkkk
 JLwA=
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Enable early debug UART support for Shikra
> 
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
