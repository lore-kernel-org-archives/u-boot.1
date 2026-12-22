Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AFBF606A334
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BHQwRt6S;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=v9Zc4YhG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CE57060AAC;
	Tue, 22 Dec 2026 19:59:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XIDpEbr5BXqo; Tue, 22 Dec 2026 19:59:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E6D8C6070A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969558;
	b=KIRZP0VdI7xHasnOzIznpnDnLV0tZqa6pInQdaTOCfKXAdps39npg/K3WmsUswhYAAHm
	 y8YXHJNUwd7coI8z8Bmhez1c4RrIkRHEv1wtf1V4hFAj7B1tLmTklWDttBYoCqGSN+FHA
	 7fag+rowNbJ4PEM6uPbScHVNbnlq8cUtjcAzWz4FWsHNlYVsSELdHdWO8296dmcHj5jjG
	 kXL2+Jy/XiFi8gEjW1oAzLI34FJgi0Iyg82JcD1r3mN0C1J9jO0GX6kCx4mfzjuylmA0b
	 2bqhVVcSj3gDQnnmtJ4mV22/C51P+5RFjVqg1Yglul66UZMbRQ70FTgzVupLzFotulw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969558;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:Subject:
	 To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lFsKfdAluW+TWm/ofyTF3seJGrt/ICyf4kBIWKlSTUM=;
	b=g90KbAGfBF4iSDicqF32oIuyiaTZ7JiNGLfeOWZGVMu7UTvAbsgsrQQiAmDekrb+syIt
	 X4YKHq8kojt5vYb13R+vo5hJMg1iLXPiXteBJFvqpdfdmR688bUxTnXDg7t1XBvYEqDLy
	 PtjHwg4yGwl82T1CGyR0GHrsvX+nTKlv3oCbEgTwzHXQe9Wj775XTG3UBw5loYMZl8qA/
	 BoUD8OSCZ6LNnG+qYbCIcGtQmh9gcsbGmpVcLCHVVwEQtpfS3l4tkWh3GgAsEL6OTL/tx
	 ToeFbpN0LjQkh1hTMRWfDh7MXsfK/RSug2ub71hxR0RgO78/MV/ysiLS72T7ZiBWqCA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797969558;
	bh=lFsKfdAluW+TWm/ofyTF3seJGrt/ICyf4kBIWKlSTUM=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BHQwRt6S/r2QTSwsQ7+HH0Y2o44mqKTxGPrr/b3isu1WJkIrJO89B1CaNIWX1ETp8
	 0jN/RJ4euEejaObNIm+3bkeU5Gt9kn0FRUk8HvuNyOt5CDEDtlsJhQjadkxX6zM0Qi
	 H0a2De92weWKQMdyvE+YFzEzDDt2jkO5Hz8AzSGyLcihD4vrkINniMj/thQO4hJtI/
	 524LWKq0VwWHhRFuhrhg97el0y0lclZwmoU4eb8ZM/ImsvFzu/EQ5QQewaU9hNbBoj
	 f/MBszrz4giVA0KpEvVuAjZ5WT5x1o4WLWdp9OmBacgif8F4AFQwcRAgHrh9yF0Ciw
	 2TDGH2nc1CwPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E6D8C6070A;
	Tue, 22 Dec 2026 19:59:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 018D91A6
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:59:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DC17C4064F
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:59:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OiAk8topvsxo for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:59:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C83A740640
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::201"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::201; helo=mout-p-201.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=v9Zc4YhG
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org
 [IPv6:2001:67c:2050:0:465::201])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C83A740640
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:59:10 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jv5YR0hF6zMlvF;
 Tue, 22 Dec 2026 20:59:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797969547;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=lFsKfdAluW+TWm/ofyTF3seJGrt/ICyf4kBIWKlSTUM=;
 b=v9Zc4YhGv9sXBCmNP6jvKchNSV7iJ0CTythknL+xqU0RT/F7PeTYHEC7uGnBnBAHpw7B2I
 eCX0Gzh/JF8ZbEUgXb3ElHBFejhszTwjsOHC+YL7DL3LCSBuDerEsU6W/xlmPVu9tJAPYW
 1/zk3fUBZG8E/SZFRDpOybUDgV/I3TNxMnlf0DHaf81VKZA70Cv/jIj1w3U7x8+p3Gi6Cl
 BGYeETUDXid8yNDisynoLKhuq9fnrjqvWm9/zI7Kk2TX1Eo5eO2ZxaiUaaaaIM8q/RdnZI
 XRPgxv8ePmm+7ljEeVyIpyia+3eHiBKoQJV2O0+s3sXNzkRJho8zjjhY8ou3ew==
Message-ID: <25fb3302-a94c-43a9-93d3-2766d59c5a3f@mailbox.org>
Date: Tue, 22 Dec 2026 16:49:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Marek Vasut <marek.vasut@mailbox.org>
Subject: Re: [PATCH v4 3/8] env: flash: Define the redundant copy pointer in
 every build
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, James Hilliard
 <james.hilliard1@gmail.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>, Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <20261218-clegoffic-env-flash-erase-v4-3-65d35a7f7e67@baylibre.com>
Content-Language: en-US
In-Reply-To: <20261218-clegoffic-env-flash-erase-v4-3-65d35a7f7e67@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: fdcab71770012c3c49b
X-MBO-RS-META: 3cewtqnfqdtbeys3jr9fw8yz5pi37n5u
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 10:47 AM, Clément Le Goffic wrote:
> flash_addr_new only exists with CONFIG_ENV_ADDR_REDUND, so code built
> for both layouts has to test that option with #ifdef.

Both layouts of what ?

> Also define it without a redundant copy. A static pointer with no
> initializer is NULL, so such code can test the pointer instead.
> 
> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
> ---
>   env/flash.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/env/flash.c b/env/flash.c
> index 0148ce2b835c..3130b35250d0 100644
> --- a/env/flash.c
> +++ b/env/flash.c
> @@ -62,6 +62,9 @@ static env_t __maybe_unused *flash_addr_new = (env_t *)CONFIG_ENV_ADDR_REDUND;
>   /* CONFIG_ENV_ADDR_REDUND is supposed to be on sector boundary */
>   static ulong __maybe_unused end_addr_new =
>   		CONFIG_ENV_ADDR_REDUND + CONFIG_ENV_SECT_SIZE - 1;
> +#else /* ! CONFIG_ENV_ADDR_REDUND */
> +
> +static env_t __maybe_unused *flash_addr_new;
>   #endif /* CONFIG_ENV_ADDR_REDUND */

There seem to be no users of this variable ?
