Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46AF606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 16:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=G90JXgUy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcQLl7xE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C06BC40AAD;
	Tue, 15 Dec 2026 16:38:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TWiAPD6TpDor; Tue, 15 Dec 2026 16:38:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C7BE34059B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797352733;
	b=FwyNMMs3WEzmm7C7UgnVlb/v+F2NK9KC6ocjeVy+GAZ3pjfN81jLfDhBBDV6DOHJ2FOw
	 CEGPEe7sSGUncWFqgGp9cgTExf2ZtDMUA7AEqEo6LIGTbWzUtVAcK/r30OvOdqCkOxaoy
	 OQm+ASKhuG/+PMYbM00a50vUiBXiESMKs7m/mK8avxmy5Ci+uIR4wb+wr2PvmoQ7X5h44
	 n/Be7X+I8p3B2vrXy0DsYAAz+sdguM8coa8soN5bqTVdWQoVUFE8fwb07m3NlTwHL7QFC
	 +BBY9tBSFZ5+1BNYMJR9ofv5Pqge0O2GqPUT3Yg3Zh89xDOvopqra098LCVJ3BnDjgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797352733;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=L+RfUSDL4m/Xy7KpBdalCDVId54JIZ+kYvAZ0FPOoM4=;
	b=GAjYWemMBc8+f+zSePmHOrG84bt4hraVEyWGgfVaKU+BdrHto+slFDePVZvBKREbtEh6
	 ZXxc0gdVM++1e6MmNUc2VxYhBxil4VTWotGXQ3oqDdx3dDYZdFhx6+7lmbQ7/2Yso/qHD
	 mwlnr9XEDKP5PdldE4eEpvs+e5ozRmTTHet7KCOiRk8xWRYlmWchrljfTZDM/073U2KZy
	 0p89EeQyyds9nWTBaEBMjF8IzVUmQvQskVb4Kh7YbP+WbGilwK7+BXorgSe+Wdft3mv4q
	 8dnNwy4q2wgCXhMmF6Fmy+cTtLtF024MPIZeEH/jfjdtOSMRq9iLb9IBrT8SXjugOfw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcQLl7xE;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797352733;
	bh=L+RfUSDL4m/Xy7KpBdalCDVId54JIZ+kYvAZ0FPOoM4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=G90JXgUyyBuhsxta2L26lmKshHHUt+uCR8b/xO46P5JnbiEhhCNlYAbT2lIzNmAwD
	 zKABs+2PzF5mlIZACzRrG7wcLC4Bh9Kg313/+Kq2uUK6F51j2rXypkpFX66480jkQy
	 axosoLlL4VYCAM+vW60Pu6TrIflu2RBKCBFFKELDVuL6p/MzwkveQVJdwq5/MXA2wc
	 UuPcrlUqfqpA2+VAHNv0R2Mpg14rWiCE3OT3niPea2FPm4Yn93TXem6lA96vPwXCsr
	 Cqhu1pkpBJnENomjAaUEgDrZ/LEYzBOC7y8OZPFxqBTIgZiItUeb5RbQUEXf3Z4nfb
	 N4jDF64GtKG2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C7BE34059B;
	Tue, 15 Dec 2026 16:38:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DA0DF372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:38:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 15C944059B
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:38:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W50FwDl2h1Yj for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 16:38:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3BB6D40471
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=LcQLl7xE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3BB6D40471
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:38:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3D09F6206A;
 Tue, 15 Dec 2026 16:38:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7531E1F00936;
 Tue, 15 Dec 2026 16:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797352727;
 bh=L+RfUSDL4m/Xy7KpBdalCDVId54JIZ+kYvAZ0FPOoM4=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=LcQLl7xE4QsLCA87I0F9t3E4tfvdVhUcf6b2RKTy7wEJqX7sFGisslkzvwooOECPt
 TqemRLM0nQltdFthyE6ZsyLNlIyEUMFkcdvvGVaH3skTJWdZQPZNid8E+UnTRXWwc9
 sYqFWZIw56FM14IOVQALkUN7tbwwV2rAcNp2TRqJNThQc59a6M2fjO0zxBmNfwLpWX
 3W3MqWGfXGMKlSXghrbSklV5WDEyIIVyrwKePnojKNCWbYeQaa8ExAVHjlcSq4hkTp
 O66fiJ36uxDWw7hWlHYG5KrlegGU9f0HfkrwHDAGdPASGb/1Og6AbEMx/BvyBB7+Le
 0z7vvj1uT2jgA==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Quentin Schulz
 <quentin.schulz@cherry.de>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, Dmitrii Merkurev <dimorinny@google.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, Adrian Freihofer
 <adrian.freihofer@siemens.com>, Heiko Schocher <hs@nabladev.com>, Neil
 Armstrong <neil.armstrong@linaro.org>, Sam Day <me@samcday.com>,
 Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
Subject: Re: [PATCH v3] fastboot: block: support interface-prefixed
 device/partition selection
In-Reply-To: <20260924-series2-fastboot-block-target-v3-1-fee713341e76@oss.qualcomm.com>
References: <20260924-series2-fastboot-block-target-v3-1-fee713341e76@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:38:45 +0100
Message-ID: <xhkdbsdzymrca.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vandhiadevan,

Thank you for the patch.

On Thu, Sep 24, 2026 at 10:37, Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com> wrote:

> Allow selecting the block interface, in addition to the device
> number, directly in the flash/erase partition argument:
>
>   [<interface>:][<device>:]<partition>
>
> This extends the existing device-prefix syntax ("<device>:<partition>")
> with an optional leading interface segment, e.g. "mtd:0:boot" or
> "scsi:4:boot". Any segment left unspecified falls back to
> CONFIG_FASTBOOT_FLASH_BLOCK_INTERFACE_NAME/
> CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID, or to the runtime override set
> via fastboot_block_set_target().
>
> Some GPT layouts use literal partition names that themselves contain
> a colon (e.g. "0:SBL"), which is ambiguous with the device-prefix
> syntax. Resolve this by checking both interpretations against the
> resolved device: a fastboot_partition_alias_<name> environment
> variable, if set, wins outright; otherwise, if both interpretations
> resolve to different existing partitions, fail with "ambiguous
> partition name" rather than silently choosing one.
>
> Signed-off-by: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
> ---
> This series lets a fastboot client select the block interface, in
> addition to the device number, directly in the flash/erase partition
> argument:
>
>   [<interface>:][<device>:]<partition>

David has a simlar series that got posted later, which includes SPL
support here:

https://lore.kernel.org/all/20261207-fastboot-multiple-flash-backends-v1-0-611b03ff70e5@baylibre.com/

Can you try out David's series if it solves your use case? I believe it
does, so I'll mark this patch as "Handled Elsewhere" on patchwork.
