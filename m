Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B427606A32F
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 16:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dqQNiGK+;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=OUmLDhfA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5698860747;
	Sun, 20 Dec 2026 16:50:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iW9ZH_SRFoe2; Sun, 20 Dec 2026 16:50:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 768356079D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797785435;
	b=KGUz4dy5qUKYP2rt21ridNyAg+VxitAe7KlAPmJYPwKuG0bpIzvnfTzgQMDIbW6F/YXL
	 5/CAZAjGUGlBFbGMCOhIRqkJS1zk9sJgzuBtkpnwbwfifnB3rpSzXWt5LCvYcZ1sNAaPl
	 QjnFvlhhYfmYzWXvGlh5Vbkbqa9vqAgi4oVpXDsHXXZchhO/zwP8tVuaUJ2+RdnrK2j0g
	 wC6ZqEOw8RU4JRealw+Db2W9/5HnNjd2DSFvMMdJECIhVGjVgRMJGqk8l+M0FfCMoFe+T
	 MVHMwdJ7X5tAodRazMSIt3+79Qy3EwSFGjuisejsWECNbjS8AjX0yVhdz/+T7SaLniw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797785435;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Virus-Scanned:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0/nHlkCkkcAhOm7YGyD9K0kBOK+JuLvf6i0oY+XMhds=;
	b=DZZv+6E3ZrKz+Wg+GNb391P76YS+ytvtnRsmydOnCPnvOvSm8dq5zipqdqlh/rhDzeOK
	 Pcvi1DL6yuYYwTLa9I3uQqLbK/2vw6pP9X8zXpvp8EHn5HjkPBdF7vf90U7EYtBVleJe3
	 51fBnhFR8Gp88oCkFp/wE4P7OUPo7ykmPRu6u1JIf3srI1zFqY5mpkb+bvrlPc/hrTqHZ
	 UecoSOAgzTwtmaF7dLNf5hWxIdD0/HxaKPLd6t5TuIAJzov0D25cDq/7CEHvEm6caAD4T
	 ELdNhDdw5d9kz19rw44CiW7nGaTcyn5n309L4kMPO2oJC+kIRny46o7IB06cZfCC/Mg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797785435;
	bh=0/nHlkCkkcAhOm7YGyD9K0kBOK+JuLvf6i0oY+XMhds=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dqQNiGK+7E2b9c4G4VGRDu+SmYWDkInXMs1n5glBGXhKiwc8NWZE3/bGhsspg7Hux
	 HM0VJ2hW5Fz9N/sW8VvS13tLk88P/F/mcx/Q4ho0NORXwUyqHRAuNTMx9QUFq22yH4
	 R0TwPW3RGT9zDg6H2AbhSg+UjQaOoiBa7orfiYppW8UwFWQpm5t+P1sbQUrVJ3PuEQ
	 C1eHR9VTkzgCiYkQ+9KapKfqw4vdBf9TTGGDTlL85KMu6P9d9S0elcJ/o5SWOcs9rJ
	 rTmGQ/S1PGYNFKUa0iJum4EqdVOvONOc5i9g/wyjFkccj6Z1geuZ+b8l0Kkk9GtxqL
	 TOsRsTym+o2Dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 768356079D;
	Sun, 20 Dec 2026 16:50:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DCFAD9DF
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 15:22:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C2F5480DA2
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 15:22:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lyPLedR2BWas for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 15:22:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F1E9680DA6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=199.89.1.16
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=199.89.1.16;
 helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256
 header.s=mr01 header.b=OUmLDhfA
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F1E9680DA6
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 15:22:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by 013.lax.mailroute.net (Postfix) with ESMTP id 4jslVq56fgzlfvpW;
 Sun, 20 Dec 2026 15:22:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
 content-transfer-encoding:content-type:content-type:in-reply-to
 :from:from:content-language:references:subject:subject
 :user-agent:mime-version:date:date:message-id:received:received;
 s=mr01; t=1797780129; x=1800372130; bh=0/nHlkCkkcAhOm7YGyD9K0kB
 OK+JuLvf6i0oY+XMhds=; b=OUmLDhfAp9P0g+9ybuXCihTH22wDPrqjXp/Qt1/J
 5mO0m5t2FIodho5nn317RcXeJ9bCj2ql0dhoM2O5DgLAkmVlmkE+WKnEHwx4SPN0
 +PqCJJVya2EXbPnHPfNEQAQ4NMpMQI5PpjV8BpE2b9JGzvjcGsoQGpVAZFzdAnIr
 MbmjCIAqFm2Mw0isyZPPCgFaihoLOp6OXROi+rffzc+V74dNglHPhuWmnuTbwBdz
 CjaehuO2ZZOTwJIHDRif6e9HuYRWXNILj2e4gIoYx6YWXXnihEt2ZAQ0BN8qJqHC
 rAKMa58viYrPN3Kq8Xlbb0zbDItukVjzD5fm3HxEc/Gh7Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 19rKxcjKGT17; Sun, 20 Dec 2026 15:22:09 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net
 [24.6.239.25])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 (Authenticated sender: bvanassche@acm.org)
 by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jslVm68lQzlfvpH;
 Sun, 20 Dec 2026 15:22:08 +0000 (UTC)
Message-ID: <29fdf00a-6084-4674-8317-8af53e4abefd@acm.org>
Date: Sun, 20 Dec 2026 07:22:07 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm: npcm7xx: enable Cortex-A9 errata 794072 and 845369
To: "William A. Kennington III" <william@wkennington.com>,
 Tom Rini <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Jim Liu <JJLIU0@nuvoton.com>, Tomer Maimon <tmaimon77@gmail.com>,
 u-boot@lists.u-boot-project.org
References: <20261220104649.884128-1-william@wkennington.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261220104649.884128-1-william@wkennington.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 16:49:59 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 2:46 AM, William A. Kennington III wrote:
> Select ARM_ERRATA_794072 and ARM_ERRATA_845369 for ARCH_NPCM7xx so
> cpu_init_cp15 sets bits 4 and 22 in the Cortex-A9 CP15 diagnostic
> control register (c15, c0, 1) on CPU 0 before enabling caches and the
> MMU:
> 
> - Erratum 794072 (bit 4, all Cortex-A9 revisions): prevent a tight DMB
>    loop from starving broadcast CP15 maintenance operations on another
>    core.
> - Erratum 845369 (bit 22, all Cortex-A9 revisions): disable transitions
>    into streaming (read-allocate) mode that can corrupt or lose writes
>    under SMP cache-line migration.
> 
> Match i.MX6 (which also uses Cortex-A9 and selects both options) so
> NPCM7xx Cortex-A9 r4p1 CPUs boot with both workarounds enabled on
> CPU 0. Adapted from Bart Van Assche's patch for the Nuvoton downstream
> tree.
> 
> Signed-off-by: William A. Kennington III <william@wkennington.com>
This is not the right way to send someone else's work upstream. The
right way to do this is as follows:
1. Ask permission off-list before sending someone else's work upstream.
2. Keep the Signed-off-by of the original author.
3. If any changes are made to the original patch, explain in square
    brackets and under the original Signed-off-by what has been changed.

If you would have contacted me before having published the above patch I
could have told you that this patch has already been queued on the
GitHub "next" branch as commit b93210ed5f54bd80c4f42c451731613526beb517.

Bart.
