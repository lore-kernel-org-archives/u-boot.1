Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE77606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 09:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OYbmXLkC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZ3jB4Qn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E88EF60821;
	Thu, 10 Dec 2026 09:41:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6ROilBsYhM0Y; Thu, 10 Dec 2026 09:41:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3FC1460809
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796895688;
	b=IDXVMTlZKjsZHqL22a1o12s25ndSs0mYGp3iphM9wEbL7d53dsdYRW7+ktLKg9mh9KFL
	 YG5Gj+AmJB1xYHs/F0kmvPGX6QmaKW5dHgS7Rw1i1dAZONEGhFEsfP4Okbnm3RMKuLDAP
	 SYPRyQ9DxMVdxh2RGUOJviT8WUDTOY7jWtZXRELy/bcYAyedCpdSekOnLH8ynkvFuXzTs
	 mhSI6ZvU0X2AXb29HmYxaeBw+Ry51M+SESx5RWr4Z/sFWpP+aUb2sTd+JdRuBqNrpY9fu
	 Ti+u9jShOVk9SiQHxs8VeceEVrO2s078Wn4TvORJzdYSwrcpqz70rN+Hrs0XZpOZatg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796895688;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=twuozY9XSyqDhHbBNWT8AIvbdfec4Vbv5ruFAUanVp4=;
	b=WZGSVITpyVuRaS7Amr3WBhxnMHn5jZFJpVvvUspcg+sQxEHoWziQhpBK6N2JnB6+g84N
	 5Y7R1QN4LUIkailW6fo7E+3PLdz7pIgS6PJEV5etl8Vn0MedgFaWeukx5KcTkBzQXQCW/
	 rLuZCymAQUuxScsS8+LwqlXpl+MHqjq8EMhfttavMYllWsSn0Aacws+gAnwP6SSBz2w/q
	 LOFKu/sgJqSZfduDpBcRuVJc7qRTwd9wHxpyE6c6MFuObD4vQTJbo/fcdNbR4wyaXLzTv
	 iHXYvKWJNjOZ7MIvOUI8KhBBFympWrdasjDkU1rwdRd6zVZ57HoMBOLk+U+q813QrEA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796895688;
	bh=twuozY9XSyqDhHbBNWT8AIvbdfec4Vbv5ruFAUanVp4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OYbmXLkCfHE4hAM+P7kxIlU8nfAffW4S2bV5GpsEE+2BADDTjJNjLMj1KqCi90oM8
	 Z5TSwK6twRaRVeTmCx68XCASSUv3+0pueGvgQyclbkOQSphtSsSknzjUKC2Tb2cChW
	 jYWdlJkKeFI9zUfPdniKaFvjfQuODMA6G+IiJSlySCjOKFAfxNqMV642m72Bc42U9/
	 2hGGQU3PugbYBNpB+QOIqIsB54xt1rO0SRe8YXP0BvppFomhw/9EqEptSpVFoHfhmV
	 Y2CwZUhOSajvHLKABlugYMWadsS4QvaMkAgx50zYxGndScBsst4xpd1rgEkBz63LcX
	 OqZIBEPhY+aZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3FC1460809;
	Thu, 10 Dec 2026 09:41:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4123D762
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:41:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3305140384
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:41:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x-ov8N3DpBi0 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:41:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 99CE7400BC
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=HZ3jB4Qn
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 99CE7400BC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:41:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 628A242211;
 Thu, 10 Dec 2026 09:41:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C496F1F00936;
 Thu, 10 Dec 2026 09:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796895684;
 bh=twuozY9XSyqDhHbBNWT8AIvbdfec4Vbv5ruFAUanVp4=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=HZ3jB4QnJB7ybZvzpbgYxm6Uivgc40Zc6choyVjWNvcJnO0LSuZRV3QIp5NxcNcgN
 TKg9pR+5ErWMdldtf8j6ItaXQ7MYGcXxUGDDgbukzCblAZlfYIRG/kNwlhBIcAJS9V
 ogE+DXbSCJOWCCbpbdFi5OkyzETxOJuMNK4qGUzeapLN9fDUaOUOnWXjyGbJdD92Iq
 MAYYQ+826AUaUug0Xxy8KgmRZWqGb6G2v8HB58Fggz/ig5/YC9Os0FlzSOW+9+v6VD
 VFp+A9c0Ar5khlXnsyeWuOOMcekyz8V4Z0A48bKePzuKNSr/HZvOISYjQxbOMNVsIl
 ljeRyujCDA7hQ==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Patrice CHOTARD <patrice.chotard@foss.st.com>, Guillaume La Roque
 <glaroque@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, Carlo
 Caione <ccaione@baylibre.com>, Igor Opaniuk
 <igor.opaniuk@oss.qualcomm.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>
Subject: Re: [PATCH] fastboot: improve the oem format command
In-Reply-To: <8fc1cfea-1305-4878-a6e5-676b351aac75@foss.st.com>
References: <20261201-upstream_fastboot_update-v1-1-8d5d17f7100d@foss.st.com>
 <179630562188.1227555.2747453212244905363.b4-review@b4>
 <7f905c8b-e1e3-41f1-987f-9bc8307bed4e@foss.st.com>
 <xhkdbwlpho79x.fsf@mkorpers-koolstof.csb>
 <8fc1cfea-1305-4878-a6e5-676b351aac75@foss.st.com>
Date: Thu, 10 Dec 2026 10:41:21 +0100
Message-ID: <xhkdbse05o4la.fsf@mkorpers-koolstof.csb>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 10:02, Patrice CHOTARD <patrice.chotard@foss.st.com> wrote:

> On 12/10/26 09:43, Mattijs Korpershoek wrote:
>> Hi Patrice,
>> 
>> On Wed, Dec 09, 2026 at 17:42, Patrice CHOTARD <patrice.chotard@foss.st.com> wrote:
>> 
>>> On 12/3/26 14:47, Guillaume La Roque wrote:
>>>> On Tue, 01 Dec 2026 17:44:31 +0100, Patrice Chotard <patrice.chotard@foss.st.com> wrote:
>>>>> Display the executed command 'gpt write' with the parameter (content of
>>>>> variables 'partitions') on the U-Boot console to provide
>>>>> information to user as it is done on other fastboot command
>>>>> (oem_partconf and oem_bootbus) and on command errors, provide an error
>>>>> message to fastboot tools.
>>>>>
>>>>> With the patch for example the trace for successful oem format command is
>>>>>
>>>>> [...]
>>>>
>>>> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
>>>>
>>>
>>> Applied to u-boot-stm32/next
>> 
>> Usually, fastboot patches go through u-boot-dfu. While I don't mind that
>> they go through a different tree, I'd preferred if we would have
>> discussed this before.
>> 
>> Could you please explain why this had to go through u-boot-stm32 ?
>
> Hi Mattijs
>
> Sorry for that.

No worries, thank you for the explanation.

>
> On U-Boot patchwork, this patch was delegated to my colleague 
> Patrick Delaunay.
> As i was in charge of collecting all patches delegated either to Patrick 
> or me to prepare STM32 pull request i take this patch.
>
> Thanks
> Patrice
>> 
>> I know that I'm not always the most responsive custodian, so if my
>> response time is the reason, let me know.
>> 
>> The patch looks good to me though.
>> 
>> Thanks
>> Mattijs
>> 
>>>
>>> Thanks
>>> Patrice
