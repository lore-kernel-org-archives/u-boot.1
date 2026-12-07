Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 911AA606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 14:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=s2zhskT5;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XxAEHAdM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0A0DE80D15;
	Mon,  7 Dec 2026 14:53:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v4M0Vpm0coZ6; Mon,  7 Dec 2026 14:53:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0F6B280C10
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796655208;
	b=GkZh07gok8dONNFDKBW5y4vyv2SWVmwECQO/nGygfDyRvF2KO/dH+P8ctYu/Q8mXqHCD
	 ap6XE6X4oFuJ/Tzz3g60M97cZy5XWYHs0mjjz8rv5rawX4CxQLdXKvGMAS8CujtbjTcmR
	 z5Gp4xY1tYV+Lnev+4yDC4F44MHdYkb0HzQkaZ9z5an0oSJqKe7qEzqNwSaasbn9bQLtH
	 Yv5uediienfusX6vHKlxDR8H1YsMKhvbL05HZnoFMWYM5OGhR1JUnk2dlqrAIE0hfi2lr
	 f7vPybGdupwoHty6zvB79Zc8Tbf0tfMH/Up6o9rxQRRgHz3JWejn3wYLskWH2LKp9nQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796655208;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+pj7W3ksFaIcbC9iaur2RCiLHjiQqq3SOfCRKbP9rSc=;
	b=GpEiP3BeqDVO9tWOThaG4dHRolopcVb3gc0lLJLkfNtiLvdh3h4Izdy/b7faOVKw8Wle
	 XM4rDzx9b+zpWfw+ixbtiagEZEm73t7jZjskG+Dk6OQzvYAHOZULP28h/3c1PA7WF7/D4
	 +bLruBkRQz2BNDwRhQf/YawvFmrgF6XL0mvqA7Sj5o/G/ml1hLdptnZK0JtDSdWmHv/TE
	 yqjuWTwlj1jUHb2Ft8S73a3EF9l0ta+mGfFAQNNtDw4jFCsG3IqAHrY4Qr3/8NvB+015v
	 kmcOMlsL5YX+xg4f3WMqRXsUpTHFy1vvZCNDRXLk+qg4MfeBrkNu2KAt6EKOUjSF0Og==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796655208;
	bh=+pj7W3ksFaIcbC9iaur2RCiLHjiQqq3SOfCRKbP9rSc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=s2zhskT5e3fBrR/9JUqlQE0ey9nozAp1agIgl+9pPsTJTavLMDWlJnrxQq1iSa5ey
	 wL0Tx2lMJTWcrOWANbxMC/SoOTtZ/fWtL4DdwP1cB7AcRgpWjMh1XpfBwFRcxhrC1T
	 5ikt/sIZ51msQWFRhITTY+jmAVxpHC/fHiiHLbgJd3/M+sO2A+4j3SoUt+R2Lg2Ims
	 9S3noTCTaI8QWHBVqeNhwiJVIpFMy23RWRETZdCeepufnkcFN/3fkYapdxW9uJbDtD
	 y30iWKZ9b8bM0ZdL5FuLuSJBe9djf6+LnxmOlTMZaGQOuaCo8qSqtvjyHOb3n9aI65
	 PINf93ytBkKFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0F6B280C10;
	Mon,  7 Dec 2026 14:53:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7DA562FF
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 14:53:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 63AF84008B
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 14:53:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jqy1d1Zgp4mK for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 14:53:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0CDFA40085
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=andrew.goodbody@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=XxAEHAdM
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0CDFA40085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 14:53:24 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-48e47347279so2490985f8f.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 06:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796655202; x=1797260002;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=+pj7W3ksFaIcbC9iaur2RCiLHjiQqq3SOfCRKbP9rSc=;
 b=XxAEHAdM8HY4tca4REBMdF6O1ODZKtRJuGfLUIBrUGlzVF0exCwCGGhu3FJvdziXF4
 5cmU1Peab9UrzPf8Kd86Wy0xQDGS9Q76EIuZcBhhvYO0XFOA6J/VCbdSVYckTZd7PSBg
 F6UITMd8Wf39+y2PosOGmuL5hQChgUEXFWxKtrFkNYJllIHYvfeB58zgGcVSWWzIiCew
 /76Y0WjY0lZQt0wO0mdITnOL5hkNyGyYh39EytK530Sz8PEsOCvauRu1xz6Gb2t3SB8p
 IrUkCfkmOxa9NuT25w541XGHguoBx5VklWE62JFuoavYqnrWu7YzXfSdz7K37sYXKwin
 8qZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796655202; x=1797260002;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+pj7W3ksFaIcbC9iaur2RCiLHjiQqq3SOfCRKbP9rSc=;
 b=MfR0dcLJh1fcvCM2P0kg+FHi4mnkLvm5W06NXfunsdP4KbYzjDhULw/Umq9eU6lrS4
 fPNnfLoZsATegPF6dHoKYeODejU3LARJq4p4/7cyDCA4MzsgfcnR+w7gn5WF7mM+fyes
 xofzsFnxdRJvZRNu1rMAwfKy4NrUnGGtqRQRdSTRpfBqwKf6GE5MBlHgVu4buHxp+C27
 xNwOreRn5ufvlTbMessGgmQc4pLDxSldFHKrBy9cNtT4mEPexxMuQDj+MEf+UG6vYUEA
 66PmMhTuxH5uEC3Q6oLYEfe5kX7i3cahaAyDlllXUfajO2VWpbpis0vEKP56MIxoY/oC
 ZAcA==
X-Gm-Message-State: AB4q+uHjdF//h7MKnarReuu3CnpSPILNXu6g77ESDfMAPHwHYghkfJKP
 C+Ej0kcm/q1jPHCjTOyjlGwFWRx79cbMCf7GU133Zwh0EU2u55mg/cmbzMI0RJ2YLr5+DUXeMlh
 /NDEaEU4=
X-Gm-Gg: AZFdTZdKvSJDe8VaURimCTEfyFfrK8BbkqkoT3xbke0SB0nqS0jVHof/Mw9Bwfd8In9
 o8WfpX0USjEU4l+iBc1UCKkH0Gkz9apn6FnWMGjiStpRXB6pViU3EGdfvQoNx6Yq51CP2dQTK0X
 wprrIvw85NbhYmc3HLiXROiy1BLVPEJcR85VjhcTTRaInYWvOxes0OS/Dqz4HcDUnQfuMuv9D+D
 wF1nnRWICVWE85gqt8eCyC2GdslEWtQeQcny2Ic2zt++4m2ZjozRpsnfQlV/9zT3723oj/RotWn
 krNl0eXMEZWqD3lg1Nm7fcTkJ1937dM79eBoFCTGgH2uPNxTQ9xNwEXs9a2Ow3A9wG563jzoKcf
 yWiPAm1gUyTgPl+OyggOUtk9Ds0xg8QKL7df0V8MUs6Ivs7NgDkQa3BOOrq5twCINfKausTVV/r
 xEQujYb/F3X5FnQTdvj3MlPTxaCv6ymE36cZVyyTBI9udJ9q8xkLeaaDrO4un5AGkBp0rLo1XUi
 OohxZqJjZRaIDYc7ExONQmSjuReVqIH26vAgLWQJ3oNARGZPtEtHm6yPBkB8ba1F3mVIKfSz5kN
 Pb2+Irhrn4FjSxnmoKhMBBa2Zbd4nz/EvqyWqTDtBMBvesErPYkChlmKKCzPn0Ww5HvGmcVu7fu
 SgKEFkw==
X-Received: by 2002:a5d:5f03:0:b0:48c:7386:af18 with SMTP id
 ffacd0b85a97d-4dd2e5cf3d1mr458776f8f.8.1796655202239; 
 Mon, 07 Dec 2026 06:53:22 -0800 (PST)
Received: from ?IPV6:2a0a:ef40:ee3:3401:9e03:152d:243c:f713?
 ([2a0a:ef40:ee3:3401:9e03:152d:243c:f713])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4dbf82ff3adsm4071997f8f.19.2026.12.07.06.53.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 06:53:21 -0800 (PST)
Message-ID: <a14cc0aa-4533-4036-a968-d6c0cf1d76e2@linaro.org>
Date: Mon, 7 Dec 2026 14:53:21 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] test: Add more tools tests to CI
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, Quentin Schulz <quentin.schulz@cherry.de>
References: <20261123-ci_more_tests-v1-1-52e9984f42cb@linaro.org>
 <20261205155426.GA2656162@bill-the-cat>
Content-Language: en-GB
From: Andrew Goodbody <andrew.goodbody@linaro.org>
In-Reply-To: <20261205155426.GA2656162@bill-the-cat>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 05/12/2026 15:54, Tom Rini wrote:
> On Mon, Nov 23, 2026 at 03:19:18PM +0000, Andrew Goodbody wrote:
> 
>> 'make check' runs various tools tests that were not being run by the CI
>> scripts. Add the missing tests to the CI scripts so that CI will be a
>> complete super set of the local test runs such as by 'make check'.
>>
>> Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
>> ---
>> This patch is in response to Tom asking what is tested by 'make check'
>> that is not tested by CI. This is the simple answer that shows what
>> tests are not being run by CI. This does not claim to say whether these
>> tests are actually useful or not.
>> ---
>>   .azure-pipelines.yml | 4 ++++
>>   .gitlab-ci.yml       | 4 ++++
>>   2 files changed, 8 insertions(+)
> 
> Unfortunately, today on next this now fails in CI:
> https://git.u-boot-project.org/u-boot/u-boot/-/jobs/165564
> https://git.u-boot-project.org/u-boot/u-boot/-/jobs/165565
> and it looks generic enough I expect Azure to fail too.
Broken by
Commit 654a4823ee79 "board: tqma6: add support for variants with 
i.MX6DP/QP CPU"

It is missing a file

$ cat configs/tqma6qp_mba6_uuu_defconfig
#include <configs/tqma6qp_mba6_defconfig>
#include <configs/tqma6_mba6_uuu.config>
$ ls -al configs/tqma6qp_mba6_defconfig
-rw-rw-r-- 1 andrew andrew 126 Dec  7 11:34 configs/tqma6qp_mba6_defconfig
$ ls -al configs/tqma6_mba6_uuu.config
ls: cannot access 'configs/tqma6_mba6_uuu.config': No such file or directory

Andrew
